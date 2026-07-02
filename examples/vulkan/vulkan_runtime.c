// vulkan_runtime.c - minimal Vulkan "hello triangle" runtime for Techlang.
//
// Vulkan calls take pointers to deeply nested C structs (VkInstanceCreateInfo,
// VkSwapchainCreateInfoKHR, VkGraphicsPipelineCreateInfo, ...) that techlang's
// struct system cannot lay out or marshal. So instead of exposing raw Vulkan
// functions like glfw.tec does for GLFW, this file does all of the real
// Vulkan setup in C and exposes four simple entry points to vulkan.tec:
//
//   tec_vk_init(window)   - create instance/device/swapchain/pipeline/etc.
//   tec_vk_draw_frame()   - render + present one frame of the triangle
//   tec_vk_wait_idle()    - block until the GPU is idle (before cleanup)
//   tec_vk_cleanup()      - destroy everything
//
// The triangle's vertices and colors are hardcoded in the vertex shader
// (see shaders/triangle.vert), so no vertex/index buffers are needed.
// Window resizing is not handled - the swapchain is sized once at init.

#define GLFW_INCLUDE_VULKAN
#include <GLFW/glfw3.h>

#include <stdlib.h>

#include "vulkan_shaders.h"

#define MAX_FRAMES_IN_FLIGHT 2

// see vulkan_constants.tec for the techlang-facing meaning of these
enum {
  VK_INIT_OK = 0,
  VK_INIT_NO_INSTANCE = 1,
  VK_INIT_NO_SURFACE = 2,
  VK_INIT_NO_DEVICE = 3,
  VK_INIT_NO_SWAPCHAIN = 4,
  VK_INIT_NO_PIPELINE = 5,
};

static GLFWwindow *g_window;

static VkInstance g_instance;
static VkSurfaceKHR g_surface;

static VkPhysicalDevice g_physicalDevice;
static VkDevice g_device;
static uint32_t g_graphicsFamily;
static uint32_t g_presentFamily;
static VkQueue g_graphicsQueue;
static VkQueue g_presentQueue;

static VkSwapchainKHR g_swapchain;
static VkFormat g_swapchainFormat;
static VkExtent2D g_swapchainExtent;
static uint32_t g_imageCount;
static VkImage *g_images;
static VkImageView *g_imageViews;
static VkFramebuffer *g_framebuffers;

static VkRenderPass g_renderPass;
static VkPipelineLayout g_pipelineLayout;
static VkPipeline g_pipeline;

static VkCommandPool g_commandPool;
static VkCommandBuffer *g_commandBuffers;

static VkSemaphore g_imageAvailable[MAX_FRAMES_IN_FLIGHT];
static VkSemaphore g_renderFinished[MAX_FRAMES_IN_FLIGHT];
static VkFence g_inFlightFence[MAX_FRAMES_IN_FLIGHT];
static int g_currentFrame;

static int createInstance(void) {
  VkApplicationInfo appInfo = {0};
  appInfo.sType = VK_STRUCTURE_TYPE_APPLICATION_INFO;
  appInfo.pApplicationName = "Techlang Vulkan Demo";
  appInfo.applicationVersion = VK_MAKE_VERSION(1, 0, 0);
  appInfo.pEngineName = "Techlang Engine";
  appInfo.engineVersion = VK_MAKE_VERSION(1, 0, 0);
  appInfo.apiVersion = VK_API_VERSION_1_0;

  uint32_t glfwExtensionCount = 0;
  const char **glfwExtensions =
      glfwGetRequiredInstanceExtensions(&glfwExtensionCount);

  VkInstanceCreateInfo createInfo = {0};
  createInfo.sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO;
  createInfo.pApplicationInfo = &appInfo;
  createInfo.enabledExtensionCount = glfwExtensionCount;
  createInfo.ppEnabledExtensionNames = glfwExtensions;

  return vkCreateInstance(&createInfo, NULL, &g_instance) == VK_SUCCESS ? 0 : 1;
}

static int pickPhysicalDeviceAndQueues(void) {
  uint32_t deviceCount = 0;
  vkEnumeratePhysicalDevices(g_instance, &deviceCount, NULL);
  if (deviceCount == 0)
    return 1;

  VkPhysicalDevice *devices = malloc(sizeof(VkPhysicalDevice) * deviceCount);
  vkEnumeratePhysicalDevices(g_instance, &deviceCount, devices);

  int found = 0;
  for (uint32_t d = 0; d < deviceCount && !found; d++) {
    VkPhysicalDevice candidate = devices[d];

    uint32_t queueFamilyCount = 0;
    vkGetPhysicalDeviceQueueFamilyProperties(candidate, &queueFamilyCount,
                                             NULL);
    VkQueueFamilyProperties *queueFamilies =
        malloc(sizeof(VkQueueFamilyProperties) * queueFamilyCount);
    vkGetPhysicalDeviceQueueFamilyProperties(candidate, &queueFamilyCount,
                                             queueFamilies);

    int graphicsFamily = -1;
    int presentFamily = -1;

    for (uint32_t i = 0; i < queueFamilyCount; i++) {
      if (queueFamilies[i].queueFlags & VK_QUEUE_GRAPHICS_BIT) {
        graphicsFamily = (int)i;
      }

      VkBool32 presentSupport = VK_FALSE;
      vkGetPhysicalDeviceSurfaceSupportKHR(candidate, i, g_surface,
                                          &presentSupport);
      if (presentSupport) {
        presentFamily = (int)i;
      }

      if (graphicsFamily != -1 && presentFamily != -1)
        break;
    }
    free(queueFamilies);

    if (graphicsFamily != -1 && presentFamily != -1) {
      g_physicalDevice = candidate;
      g_graphicsFamily = (uint32_t)graphicsFamily;
      g_presentFamily = (uint32_t)presentFamily;
      found = 1;
    }
  }

  free(devices);
  return found ? 0 : 1;
}

static int createLogicalDevice(void) {
  float priority = 1.0f;

  VkDeviceQueueCreateInfo queueCreateInfos[2];
  uint32_t queueCreateCount = 0;

  queueCreateInfos[queueCreateCount] = (VkDeviceQueueCreateInfo){0};
  queueCreateInfos[queueCreateCount].sType =
      VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO;
  queueCreateInfos[queueCreateCount].queueFamilyIndex = g_graphicsFamily;
  queueCreateInfos[queueCreateCount].queueCount = 1;
  queueCreateInfos[queueCreateCount].pQueuePriorities = &priority;
  queueCreateCount++;

  if (g_presentFamily != g_graphicsFamily) {
    queueCreateInfos[queueCreateCount] = (VkDeviceQueueCreateInfo){0};
    queueCreateInfos[queueCreateCount].sType =
        VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO;
    queueCreateInfos[queueCreateCount].queueFamilyIndex = g_presentFamily;
    queueCreateInfos[queueCreateCount].queueCount = 1;
    queueCreateInfos[queueCreateCount].pQueuePriorities = &priority;
    queueCreateCount++;
  }

  const char *deviceExtensions[] = {VK_KHR_SWAPCHAIN_EXTENSION_NAME};

  VkDeviceCreateInfo createInfo = {0};
  createInfo.sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO;
  createInfo.pQueueCreateInfos = queueCreateInfos;
  createInfo.queueCreateInfoCount = queueCreateCount;
  createInfo.enabledExtensionCount = 1;
  createInfo.ppEnabledExtensionNames = deviceExtensions;

  if (vkCreateDevice(g_physicalDevice, &createInfo, NULL, &g_device) !=
      VK_SUCCESS)
    return 1;

  vkGetDeviceQueue(g_device, g_graphicsFamily, 0, &g_graphicsQueue);
  vkGetDeviceQueue(g_device, g_presentFamily, 0, &g_presentQueue);
  return 0;
}

static int createSwapchain(void) {
  VkSurfaceCapabilitiesKHR capabilities;
  vkGetPhysicalDeviceSurfaceCapabilitiesKHR(g_physicalDevice, g_surface,
                                            &capabilities);

  uint32_t formatCount = 0;
  vkGetPhysicalDeviceSurfaceFormatsKHR(g_physicalDevice, g_surface,
                                       &formatCount, NULL);
  VkSurfaceFormatKHR *formats = malloc(sizeof(VkSurfaceFormatKHR) * formatCount);
  vkGetPhysicalDeviceSurfaceFormatsKHR(g_physicalDevice, g_surface,
                                       &formatCount, formats);

  VkSurfaceFormatKHR chosenFormat = formats[0];
  for (uint32_t i = 0; i < formatCount; i++) {
    if (formats[i].format == VK_FORMAT_B8G8R8A8_SRGB &&
        formats[i].colorSpace == VK_COLOR_SPACE_SRGB_NONLINEAR_KHR) {
      chosenFormat = formats[i];
      break;
    }
  }
  free(formats);

  uint32_t presentModeCount = 0;
  vkGetPhysicalDeviceSurfacePresentModesKHR(g_physicalDevice, g_surface,
                                            &presentModeCount, NULL);
  VkPresentModeKHR *presentModes =
      malloc(sizeof(VkPresentModeKHR) * presentModeCount);
  vkGetPhysicalDeviceSurfacePresentModesKHR(g_physicalDevice, g_surface,
                                            &presentModeCount, presentModes);

  VkPresentModeKHR chosenPresentMode = VK_PRESENT_MODE_FIFO_KHR;
  for (uint32_t i = 0; i < presentModeCount; i++) {
    if (presentModes[i] == VK_PRESENT_MODE_MAILBOX_KHR) {
      chosenPresentMode = VK_PRESENT_MODE_MAILBOX_KHR;
      break;
    }
  }
  free(presentModes);

  VkExtent2D extent;
  if (capabilities.currentExtent.width != 0xFFFFFFFFu) {
    extent = capabilities.currentExtent;
  } else {
    int width, height;
    glfwGetFramebufferSize(g_window, &width, &height);
    extent.width = (uint32_t)width;
    extent.height = (uint32_t)height;
  }

  uint32_t imageCount = capabilities.minImageCount + 1;
  if (capabilities.maxImageCount > 0 &&
      imageCount > capabilities.maxImageCount) {
    imageCount = capabilities.maxImageCount;
  }

  VkSwapchainCreateInfoKHR createInfo = {0};
  createInfo.sType = VK_STRUCTURE_TYPE_SWAPCHAIN_CREATE_INFO_KHR;
  createInfo.surface = g_surface;
  createInfo.minImageCount = imageCount;
  createInfo.imageFormat = chosenFormat.format;
  createInfo.imageColorSpace = chosenFormat.colorSpace;
  createInfo.imageExtent = extent;
  createInfo.imageArrayLayers = 1;
  createInfo.imageUsage = VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT;

  uint32_t queueFamilyIndices[] = {g_graphicsFamily, g_presentFamily};
  if (g_graphicsFamily != g_presentFamily) {
    createInfo.imageSharingMode = VK_SHARING_MODE_CONCURRENT;
    createInfo.queueFamilyIndexCount = 2;
    createInfo.pQueueFamilyIndices = queueFamilyIndices;
  } else {
    createInfo.imageSharingMode = VK_SHARING_MODE_EXCLUSIVE;
  }

  createInfo.preTransform = capabilities.currentTransform;
  createInfo.compositeAlpha = VK_COMPOSITE_ALPHA_OPAQUE_BIT_KHR;
  createInfo.presentMode = chosenPresentMode;
  createInfo.clipped = VK_TRUE;

  if (vkCreateSwapchainKHR(g_device, &createInfo, NULL, &g_swapchain) !=
      VK_SUCCESS)
    return 1;

  g_swapchainFormat = chosenFormat.format;
  g_swapchainExtent = extent;

  vkGetSwapchainImagesKHR(g_device, g_swapchain, &g_imageCount, NULL);
  g_images = malloc(sizeof(VkImage) * g_imageCount);
  vkGetSwapchainImagesKHR(g_device, g_swapchain, &g_imageCount, g_images);

  g_imageViews = malloc(sizeof(VkImageView) * g_imageCount);
  for (uint32_t i = 0; i < g_imageCount; i++) {
    VkImageViewCreateInfo viewInfo = {0};
    viewInfo.sType = VK_STRUCTURE_TYPE_IMAGE_VIEW_CREATE_INFO;
    viewInfo.image = g_images[i];
    viewInfo.viewType = VK_IMAGE_VIEW_TYPE_2D;
    viewInfo.format = g_swapchainFormat;
    viewInfo.components.r = VK_COMPONENT_SWIZZLE_IDENTITY;
    viewInfo.components.g = VK_COMPONENT_SWIZZLE_IDENTITY;
    viewInfo.components.b = VK_COMPONENT_SWIZZLE_IDENTITY;
    viewInfo.components.a = VK_COMPONENT_SWIZZLE_IDENTITY;
    viewInfo.subresourceRange.aspectMask = VK_IMAGE_ASPECT_COLOR_BIT;
    viewInfo.subresourceRange.levelCount = 1;
    viewInfo.subresourceRange.layerCount = 1;

    if (vkCreateImageView(g_device, &viewInfo, NULL, &g_imageViews[i]) !=
        VK_SUCCESS)
      return 1;
  }

  return 0;
}

static int createRenderPass(void) {
  VkAttachmentDescription colorAttachment = {0};
  colorAttachment.format = g_swapchainFormat;
  colorAttachment.samples = VK_SAMPLE_COUNT_1_BIT;
  colorAttachment.loadOp = VK_ATTACHMENT_LOAD_OP_CLEAR;
  colorAttachment.storeOp = VK_ATTACHMENT_STORE_OP_STORE;
  colorAttachment.stencilLoadOp = VK_ATTACHMENT_LOAD_OP_DONT_CARE;
  colorAttachment.stencilStoreOp = VK_ATTACHMENT_STORE_OP_DONT_CARE;
  colorAttachment.initialLayout = VK_IMAGE_LAYOUT_UNDEFINED;
  colorAttachment.finalLayout = VK_IMAGE_LAYOUT_PRESENT_SRC_KHR;

  VkAttachmentReference colorAttachmentRef = {0};
  colorAttachmentRef.attachment = 0;
  colorAttachmentRef.layout = VK_IMAGE_LAYOUT_COLOR_ATTACHMENT_OPTIMAL;

  VkSubpassDescription subpass = {0};
  subpass.pipelineBindPoint = VK_PIPELINE_BIND_POINT_GRAPHICS;
  subpass.colorAttachmentCount = 1;
  subpass.pColorAttachments = &colorAttachmentRef;

  VkSubpassDependency dependency = {0};
  dependency.srcSubpass = VK_SUBPASS_EXTERNAL;
  dependency.dstSubpass = 0;
  dependency.srcStageMask = VK_PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT;
  dependency.srcAccessMask = 0;
  dependency.dstStageMask = VK_PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT;
  dependency.dstAccessMask = VK_ACCESS_COLOR_ATTACHMENT_WRITE_BIT;

  VkRenderPassCreateInfo renderPassInfo = {0};
  renderPassInfo.sType = VK_STRUCTURE_TYPE_RENDER_PASS_CREATE_INFO;
  renderPassInfo.attachmentCount = 1;
  renderPassInfo.pAttachments = &colorAttachment;
  renderPassInfo.subpassCount = 1;
  renderPassInfo.pSubpasses = &subpass;
  renderPassInfo.dependencyCount = 1;
  renderPassInfo.pDependencies = &dependency;

  return vkCreateRenderPass(g_device, &renderPassInfo, NULL, &g_renderPass) ==
                 VK_SUCCESS
             ? 0
             : 1;
}

static VkShaderModule createShaderModule(const unsigned char *code,
                                         unsigned int len) {
  VkShaderModuleCreateInfo createInfo = {0};
  createInfo.sType = VK_STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO;
  createInfo.codeSize = len;
  createInfo.pCode = (const uint32_t *)code;

  VkShaderModule module;
  if (vkCreateShaderModule(g_device, &createInfo, NULL, &module) !=
      VK_SUCCESS)
    return VK_NULL_HANDLE;
  return module;
}

static int createGraphicsPipeline(void) {
  VkShaderModule vertModule = createShaderModule(triangle_vert_spv,
                                                  triangle_vert_spv_len);
  VkShaderModule fragModule = createShaderModule(triangle_frag_spv,
                                                  triangle_frag_spv_len);
  if (!vertModule || !fragModule)
    return 1;

  VkPipelineShaderStageCreateInfo vertStage = {0};
  vertStage.sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
  vertStage.stage = VK_SHADER_STAGE_VERTEX_BIT;
  vertStage.module = vertModule;
  vertStage.pName = "main";

  VkPipelineShaderStageCreateInfo fragStage = {0};
  fragStage.sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
  fragStage.stage = VK_SHADER_STAGE_FRAGMENT_BIT;
  fragStage.module = fragModule;
  fragStage.pName = "main";

  VkPipelineShaderStageCreateInfo stages[] = {vertStage, fragStage};

  VkPipelineVertexInputStateCreateInfo vertexInput = {0};
  vertexInput.sType =
      VK_STRUCTURE_TYPE_PIPELINE_VERTEX_INPUT_STATE_CREATE_INFO;

  VkPipelineInputAssemblyStateCreateInfo inputAssembly = {0};
  inputAssembly.sType =
      VK_STRUCTURE_TYPE_PIPELINE_INPUT_ASSEMBLY_STATE_CREATE_INFO;
  inputAssembly.topology = VK_PRIMITIVE_TOPOLOGY_TRIANGLE_LIST;

  VkViewport viewport = {0};
  viewport.width = (float)g_swapchainExtent.width;
  viewport.height = (float)g_swapchainExtent.height;
  viewport.minDepth = 0.0f;
  viewport.maxDepth = 1.0f;

  VkRect2D scissor = {0};
  scissor.extent = g_swapchainExtent;

  VkPipelineViewportStateCreateInfo viewportState = {0};
  viewportState.sType = VK_STRUCTURE_TYPE_PIPELINE_VIEWPORT_STATE_CREATE_INFO;
  viewportState.viewportCount = 1;
  viewportState.pViewports = &viewport;
  viewportState.scissorCount = 1;
  viewportState.pScissors = &scissor;

  VkPipelineRasterizationStateCreateInfo rasterizer = {0};
  rasterizer.sType =
      VK_STRUCTURE_TYPE_PIPELINE_RASTERIZATION_STATE_CREATE_INFO;
  rasterizer.polygonMode = VK_POLYGON_MODE_FILL;
  rasterizer.lineWidth = 1.0f;
  rasterizer.cullMode = VK_CULL_MODE_NONE;
  rasterizer.frontFace = VK_FRONT_FACE_CLOCKWISE;

  VkPipelineMultisampleStateCreateInfo multisampling = {0};
  multisampling.sType =
      VK_STRUCTURE_TYPE_PIPELINE_MULTISAMPLE_STATE_CREATE_INFO;
  multisampling.rasterizationSamples = VK_SAMPLE_COUNT_1_BIT;
  multisampling.minSampleShading = 1.0f;

  VkPipelineColorBlendAttachmentState colorBlendAttachment = {0};
  colorBlendAttachment.colorWriteMask =
      VK_COLOR_COMPONENT_R_BIT | VK_COLOR_COMPONENT_G_BIT |
      VK_COLOR_COMPONENT_B_BIT | VK_COLOR_COMPONENT_A_BIT;
  colorBlendAttachment.blendEnable = VK_FALSE;

  VkPipelineColorBlendStateCreateInfo colorBlending = {0};
  colorBlending.sType =
      VK_STRUCTURE_TYPE_PIPELINE_COLOR_BLEND_STATE_CREATE_INFO;
  colorBlending.attachmentCount = 1;
  colorBlending.pAttachments = &colorBlendAttachment;

  VkPipelineLayoutCreateInfo layoutInfo = {0};
  layoutInfo.sType = VK_STRUCTURE_TYPE_PIPELINE_LAYOUT_CREATE_INFO;

  if (vkCreatePipelineLayout(g_device, &layoutInfo, NULL,
                             &g_pipelineLayout) != VK_SUCCESS)
    return 1;

  VkGraphicsPipelineCreateInfo pipelineInfo = {0};
  pipelineInfo.sType = VK_STRUCTURE_TYPE_GRAPHICS_PIPELINE_CREATE_INFO;
  pipelineInfo.stageCount = 2;
  pipelineInfo.pStages = stages;
  pipelineInfo.pVertexInputState = &vertexInput;
  pipelineInfo.pInputAssemblyState = &inputAssembly;
  pipelineInfo.pViewportState = &viewportState;
  pipelineInfo.pRasterizationState = &rasterizer;
  pipelineInfo.pMultisampleState = &multisampling;
  pipelineInfo.pColorBlendState = &colorBlending;
  pipelineInfo.layout = g_pipelineLayout;
  pipelineInfo.renderPass = g_renderPass;
  pipelineInfo.subpass = 0;

  VkResult result = vkCreateGraphicsPipelines(
      g_device, VK_NULL_HANDLE, 1, &pipelineInfo, NULL, &g_pipeline);

  vkDestroyShaderModule(g_device, vertModule, NULL);
  vkDestroyShaderModule(g_device, fragModule, NULL);

  return result == VK_SUCCESS ? 0 : 1;
}

static int createFramebuffers(void) {
  g_framebuffers = malloc(sizeof(VkFramebuffer) * g_imageCount);

  for (uint32_t i = 0; i < g_imageCount; i++) {
    VkImageView attachments[] = {g_imageViews[i]};

    VkFramebufferCreateInfo framebufferInfo = {0};
    framebufferInfo.sType = VK_STRUCTURE_TYPE_FRAMEBUFFER_CREATE_INFO;
    framebufferInfo.renderPass = g_renderPass;
    framebufferInfo.attachmentCount = 1;
    framebufferInfo.pAttachments = attachments;
    framebufferInfo.width = g_swapchainExtent.width;
    framebufferInfo.height = g_swapchainExtent.height;
    framebufferInfo.layers = 1;

    if (vkCreateFramebuffer(g_device, &framebufferInfo, NULL,
                            &g_framebuffers[i]) != VK_SUCCESS)
      return 1;
  }
  return 0;
}

static int createCommandPoolAndBuffers(void) {
  VkCommandPoolCreateInfo poolInfo = {0};
  poolInfo.sType = VK_STRUCTURE_TYPE_COMMAND_POOL_CREATE_INFO;
  poolInfo.queueFamilyIndex = g_graphicsFamily;

  if (vkCreateCommandPool(g_device, &poolInfo, NULL, &g_commandPool) !=
      VK_SUCCESS)
    return 1;

  g_commandBuffers = malloc(sizeof(VkCommandBuffer) * g_imageCount);

  VkCommandBufferAllocateInfo allocInfo = {0};
  allocInfo.sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_ALLOCATE_INFO;
  allocInfo.commandPool = g_commandPool;
  allocInfo.level = VK_COMMAND_BUFFER_LEVEL_PRIMARY;
  allocInfo.commandBufferCount = g_imageCount;

  if (vkAllocateCommandBuffers(g_device, &allocInfo, g_commandBuffers) !=
      VK_SUCCESS)
    return 1;

  VkClearValue clearColor = {{{0.01f, 0.01f, 0.03f, 1.0f}}};

  for (uint32_t i = 0; i < g_imageCount; i++) {
    VkCommandBufferBeginInfo beginInfo = {0};
    beginInfo.sType = VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO;

    if (vkBeginCommandBuffer(g_commandBuffers[i], &beginInfo) != VK_SUCCESS)
      return 1;

    VkRenderPassBeginInfo renderPassInfo = {0};
    renderPassInfo.sType = VK_STRUCTURE_TYPE_RENDER_PASS_BEGIN_INFO;
    renderPassInfo.renderPass = g_renderPass;
    renderPassInfo.framebuffer = g_framebuffers[i];
    renderPassInfo.renderArea.extent = g_swapchainExtent;
    renderPassInfo.clearValueCount = 1;
    renderPassInfo.pClearValues = &clearColor;

    vkCmdBeginRenderPass(g_commandBuffers[i], &renderPassInfo,
                         VK_SUBPASS_CONTENTS_INLINE);
    vkCmdBindPipeline(g_commandBuffers[i], VK_PIPELINE_BIND_POINT_GRAPHICS,
                      g_pipeline);
    vkCmdDraw(g_commandBuffers[i], 3, 1, 0, 0);
    vkCmdEndRenderPass(g_commandBuffers[i]);

    if (vkEndCommandBuffer(g_commandBuffers[i]) != VK_SUCCESS)
      return 1;
  }

  return 0;
}

static int createSyncObjects(void) {
  VkSemaphoreCreateInfo semaphoreInfo = {0};
  semaphoreInfo.sType = VK_STRUCTURE_TYPE_SEMAPHORE_CREATE_INFO;

  VkFenceCreateInfo fenceInfo = {0};
  fenceInfo.sType = VK_STRUCTURE_TYPE_FENCE_CREATE_INFO;
  fenceInfo.flags = VK_FENCE_CREATE_SIGNALED_BIT;

  for (int i = 0; i < MAX_FRAMES_IN_FLIGHT; i++) {
    if (vkCreateSemaphore(g_device, &semaphoreInfo, NULL,
                          &g_imageAvailable[i]) != VK_SUCCESS ||
        vkCreateSemaphore(g_device, &semaphoreInfo, NULL,
                          &g_renderFinished[i]) != VK_SUCCESS ||
        vkCreateFence(g_device, &fenceInfo, NULL, &g_inFlightFence[i]) !=
            VK_SUCCESS) {
      return 1;
    }
  }
  return 0;
}

int tec_vk_init(void *window) {
  g_window = (GLFWwindow *)window;

  if (createInstance() != 0)
    return VK_INIT_NO_INSTANCE;

  if (glfwCreateWindowSurface(g_instance, g_window, NULL, &g_surface) !=
      VK_SUCCESS)
    return VK_INIT_NO_SURFACE;

  if (pickPhysicalDeviceAndQueues() != 0 || createLogicalDevice() != 0)
    return VK_INIT_NO_DEVICE;

  if (createSwapchain() != 0)
    return VK_INIT_NO_SWAPCHAIN;

  if (createRenderPass() != 0 || createGraphicsPipeline() != 0 ||
      createFramebuffers() != 0 || createCommandPoolAndBuffers() != 0 ||
      createSyncObjects() != 0)
    return VK_INIT_NO_PIPELINE;

  return VK_INIT_OK;
}

void tec_vk_draw_frame(void) {
  vkWaitForFences(g_device, 1, &g_inFlightFence[g_currentFrame], VK_TRUE,
                 UINT64_MAX);

  uint32_t imageIndex;
  VkResult acquireResult = vkAcquireNextImageKHR(
      g_device, g_swapchain, UINT64_MAX, g_imageAvailable[g_currentFrame],
      VK_NULL_HANDLE, &imageIndex);
  if (acquireResult != VK_SUCCESS && acquireResult != VK_SUBOPTIMAL_KHR)
    return;

  vkResetFences(g_device, 1, &g_inFlightFence[g_currentFrame]);

  VkSemaphore waitSemaphores[] = {g_imageAvailable[g_currentFrame]};
  VkPipelineStageFlags waitStages[] = {
      VK_PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT};
  VkSemaphore signalSemaphores[] = {g_renderFinished[g_currentFrame]};

  VkSubmitInfo submitInfo = {0};
  submitInfo.sType = VK_STRUCTURE_TYPE_SUBMIT_INFO;
  submitInfo.waitSemaphoreCount = 1;
  submitInfo.pWaitSemaphores = waitSemaphores;
  submitInfo.pWaitDstStageMask = waitStages;
  submitInfo.commandBufferCount = 1;
  submitInfo.pCommandBuffers = &g_commandBuffers[imageIndex];
  submitInfo.signalSemaphoreCount = 1;
  submitInfo.pSignalSemaphores = signalSemaphores;

  vkQueueSubmit(g_graphicsQueue, 1, &submitInfo, g_inFlightFence[g_currentFrame]);

  VkSwapchainKHR swapchains[] = {g_swapchain};

  VkPresentInfoKHR presentInfo = {0};
  presentInfo.sType = VK_STRUCTURE_TYPE_PRESENT_INFO_KHR;
  presentInfo.waitSemaphoreCount = 1;
  presentInfo.pWaitSemaphores = signalSemaphores;
  presentInfo.swapchainCount = 1;
  presentInfo.pSwapchains = swapchains;
  presentInfo.pImageIndices = &imageIndex;

  vkQueuePresentKHR(g_presentQueue, &presentInfo);

  g_currentFrame = (g_currentFrame + 1) % MAX_FRAMES_IN_FLIGHT;
}

void tec_vk_wait_idle(void) { vkDeviceWaitIdle(g_device); }

void tec_vk_cleanup(void) {
  for (int i = 0; i < MAX_FRAMES_IN_FLIGHT; i++) {
    vkDestroySemaphore(g_device, g_imageAvailable[i], NULL);
    vkDestroySemaphore(g_device, g_renderFinished[i], NULL);
    vkDestroyFence(g_device, g_inFlightFence[i], NULL);
  }

  vkDestroyCommandPool(g_device, g_commandPool, NULL);
  free(g_commandBuffers);

  for (uint32_t i = 0; i < g_imageCount; i++) {
    vkDestroyFramebuffer(g_device, g_framebuffers[i], NULL);
  }
  free(g_framebuffers);

  vkDestroyPipeline(g_device, g_pipeline, NULL);
  vkDestroyPipelineLayout(g_device, g_pipelineLayout, NULL);
  vkDestroyRenderPass(g_device, g_renderPass, NULL);

  for (uint32_t i = 0; i < g_imageCount; i++) {
    vkDestroyImageView(g_device, g_imageViews[i], NULL);
  }
  free(g_imageViews);
  free(g_images);

  vkDestroySwapchainKHR(g_device, g_swapchain, NULL);
  vkDestroyDevice(g_device, NULL);
  vkDestroySurfaceKHR(g_instance, g_surface, NULL);
  vkDestroyInstance(g_instance, NULL);
}
