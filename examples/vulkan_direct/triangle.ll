; ModuleID = 'techlang'
source_filename = "techlang"

%vk_present_info = type { i32, ptr, i32, ptr, i32, ptr, ptr, ptr }
%vk_submit_info = type { i32, ptr, i32, ptr, ptr, i32, ptr, i32, ptr }
%vk_fence_create_info = type { i32, ptr, i32 }
%vk_semaphore_create_info = type { i32, ptr, i32 }
%vk_render_pass_begin_info = type { i32, ptr, ptr, ptr, %vk_rect_2d, i32, ptr }
%vk_rect_2d = type { %vk_offset_2d, %vk_extent_2d }
%vk_offset_2d = type { i32, i32 }
%vk_extent_2d = type { i32, i32 }
%vk_command_buffer_begin_info = type { i32, ptr, i32, ptr }
%vk_clear_value = type { float, float, float, float }
%vk_command_buffer_allocate_info = type { i32, ptr, ptr, i32, i32 }
%vk_command_pool_create_info = type { i32, ptr, i32, i32 }
%vk_framebuffer_create_info = type { i32, ptr, i32, ptr, i32, ptr, i32, i32, i32 }
%vk_graphics_pipeline_create_info = type { i32, ptr, i32, i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i32, ptr, i32 }
%vk_pipeline_layout_create_info = type { i32, ptr, i32, i32, ptr, i32, ptr }
%vk_pipeline_color_blend_state_create_info = type { i32, ptr, i32, i32, i32, i32, ptr, float, float, float, float }
%vk_pipeline_color_blend_attachment_state = type { i32, i32, i32, i32, i32, i32, i32, i32 }
%vk_pipeline_multisample_state_create_info = type { i32, ptr, i32, i32, i32, float, ptr, i32, i32 }
%vk_pipeline_rasterization_state_create_info = type { i32, ptr, i32, i32, i32, i32, i32, i32, i32, float, float, float, float }
%vk_pipeline_viewport_state_create_info = type { i32, ptr, i32, i32, ptr, i32, ptr }
%vk_viewport = type { float, float, float, float, float, float }
%vk_pipeline_input_assembly_state_create_info = type { i32, ptr, i32, i32, i32 }
%vk_pipeline_vertex_input_state_create_info = type { i32, ptr, i32, i32, ptr, i32, ptr }
%vk_pipeline_shader_stage_create_info = type { i32, ptr, i32, i32, ptr, ptr, ptr }
%vk_shader_module_create_info = type { i32, ptr, i32, i64, ptr }
%vk_render_pass_create_info = type { i32, ptr, i32, i32, ptr, i32, ptr, i32, ptr }
%vk_subpass_dependency = type { i32, i32, i32, i32, i32, i32, i32 }
%vk_subpass_description = type { i32, i32, i32, ptr, i32, ptr, ptr, ptr, i32, ptr }
%vk_attachment_reference = type { i32, i32 }
%vk_attachment_description = type { i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%vk_image_view_create_info = type { i32, ptr, i32, ptr, i32, i32, %vk_component_mapping, %vk_image_subresource_range }
%vk_component_mapping = type { i32, i32, i32, i32 }
%vk_image_subresource_range = type { i32, i32, i32, i32, i32 }
%vk_swapchain_create_info = type { i32, ptr, i32, ptr, i32, i32, i32, %vk_extent_2d, i32, i32, i32, i32, ptr, i32, i32, i32, i32, ptr }
%vk_surface_capabilities = type { i32, i32, %vk_extent_2d, %vk_extent_2d, %vk_extent_2d, i32, i32, i32, i32, i32 }
%vk_device_create_info = type { i32, ptr, i32, i32, ptr, i32, ptr, i32, ptr, ptr }
%vk_device_queue_create_info = type { i32, ptr, i32, i32, i32, ptr }
%vk_instance_create_info = type { i32, ptr, i32, ptr, i32, ptr, i32, ptr }
%vk_application_info = type { i32, ptr, ptr, i32, ptr, i32, i32 }
%vk_queue_family_properties = type { i32, i32, i32, %vk_extent_3d }
%vk_extent_3d = type { i32, i32, i32 }
%vk_surface_format = type { i32, i32 }

@str = private unnamed_addr constant [22 x i8] c"Failed to init GLFW!\0A\00", align 1
@str.1 = private unnamed_addr constant [32 x i8] c"Techlang Vulkan Direct Triangle\00", align 1
@str.2 = private unnamed_addr constant [26 x i8] c"Failed to create window!\0A\00", align 1
@str.3 = private unnamed_addr constant [28 x i8] c"Techlang Vulkan Direct Demo\00", align 1
@str.4 = private unnamed_addr constant [16 x i8] c"Techlang Engine\00", align 1
@str.5 = private unnamed_addr constant [35 x i8] c"Failed to create Vulkan instance!\0A\00", align 1
@str.6 = private unnamed_addr constant [19 x i8] c"Instance created.\0A\00", align 1
@str.7 = private unnamed_addr constant [27 x i8] c"Failed to create surface!\0A\00", align 1
@str.8 = private unnamed_addr constant [18 x i8] c"Surface created.\0A\00", align 1
@str.9 = private unnamed_addr constant [30 x i8] c"No Vulkan-capable GPU found!\0A\00", align 1
@str.10 = private unnamed_addr constant [39 x i8] c"No suitable GPU/queue families found!\0A\00", align 1
@str.11 = private unnamed_addr constant [27 x i8] c"Physical device selected.\0A\00", align 1
@str.12 = private unnamed_addr constant [17 x i8] c"VK_KHR_swapchain\00", align 1
@str.13 = private unnamed_addr constant [34 x i8] c"Failed to create logical device!\0A\00", align 1
@str.14 = private unnamed_addr constant [25 x i8] c"Logical device created.\0A\00", align 1
@str.15 = private unnamed_addr constant [29 x i8] c"Failed to create swapchain!\0A\00", align 1
@str.16 = private unnamed_addr constant [20 x i8] c"Swapchain created.\0A\00", align 1
@str.17 = private unnamed_addr constant [22 x i8] c"Image views created.\0A\00", align 1
@str.18 = private unnamed_addr constant [31 x i8] c"Failed to create render pass!\0A\00", align 1
@str.19 = private unnamed_addr constant [22 x i8] c"Render pass created.\0A\00", align 1
@str.20 = private unnamed_addr constant [26 x i8] c"shaders/triangle.vert.spv\00", align 1
@str.21 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@str.22 = private unnamed_addr constant [26 x i8] c"shaders/triangle.frag.spv\00", align 1
@str.23 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@str.24 = private unnamed_addr constant [34 x i8] c"Failed to create shader modules!\0A\00", align 1
@str.25 = private unnamed_addr constant [25 x i8] c"Shader modules created.\0A\00", align 1
@str.26 = private unnamed_addr constant [5 x i8] c"main\00", align 1
@str.27 = private unnamed_addr constant [5 x i8] c"main\00", align 1
@str.28 = private unnamed_addr constant [35 x i8] c"Failed to create pipeline layout!\0A\00", align 1
@str.29 = private unnamed_addr constant [37 x i8] c"Failed to create graphics pipeline!\0A\00", align 1
@str.30 = private unnamed_addr constant [28 x i8] c"Graphics pipeline created.\0A\00", align 1
@str.31 = private unnamed_addr constant [23 x i8] c"Framebuffers created.\0A\00", align 1
@str.32 = private unnamed_addr constant [27 x i8] c"Command buffers recorded.\0A\00", align 1
@str.33 = private unnamed_addr constant [23 x i8] c"Sync objects created.\0A\00", align 1
@str.34 = private unnamed_addr constant [37 x i8] c"Setup complete, rendering triangle!\0A\00", align 1
@str.35 = private unnamed_addr constant [28 x i8] c"Escape pressed, closing...\0A\00", align 1
@str.36 = private unnamed_addr constant [7 x i8] c"Done!\0A\00", align 1

declare i32 @printf(ptr, ...)

declare void @tec_print_newline()

declare void @tec_print_int(i32)

declare void @tec_print_float(float)

declare void @tec_print_string(ptr)

declare void @tec_print_char(i8)

declare void @tec_print_bool(i1)

declare void @tec_exit(i32)

declare i32 @tec_readInt()

declare float @tec_readFloat()

declare float @tec_sqrt(float)

declare ptr @tec_file_open(ptr, ptr)

declare void @tec_file_close(ptr)

declare void @tec_file_write(ptr, ptr)

declare ptr @tec_file_read_line(ptr)

declare i32 @tec_file_eof(ptr)

declare void @tec_file_delete(ptr)

declare ptr @tec_concat(ptr, ptr)

declare i32 @tec_string_length(ptr)

declare i32 @tec_string_equals(ptr, ptr)

declare ptr @tec_string_substring(ptr, i32, i32)

declare i32 @glfwInit()

declare void @glfwTerminate()

declare ptr @glfwCreateWindow(i32, i32, ptr, ptr, ptr)

declare void @glfwDestroyWindow(ptr)

declare i32 @glfwWindowShouldClose(ptr)

declare void @glfwPollEvents()

declare void @glfwSwapBuffers(ptr)

declare void @glfwWindowHint(i32, i32)

declare i32 @glfwGetKey(ptr, i32)

declare double @glfwGetTime()

declare void @glfwGetFramebufferSize(ptr, ptr, ptr)

declare i32 @glfwVulkanSupported()

declare ptr @glfwGetRequiredInstanceExtensions(ptr)

declare i32 @glfwCreateWindowSurface(ptr, ptr, ptr, ptr)

declare i32 @vkCreateInstance(ptr, ptr, ptr)

declare void @vkDestroyInstance(ptr, ptr)

declare i32 @vkEnumeratePhysicalDevices(ptr, ptr, ptr)

declare void @vkGetPhysicalDeviceQueueFamilyProperties(ptr, ptr, ptr)

declare i32 @vkGetPhysicalDeviceSurfaceSupportKHR(ptr, i32, ptr, ptr)

declare i32 @vkCreateDevice(ptr, ptr, ptr, ptr)

declare void @vkDestroyDevice(ptr, ptr)

declare void @vkGetDeviceQueue(ptr, i32, i32, ptr)

declare i32 @vkDeviceWaitIdle(ptr)

declare void @vkDestroySurfaceKHR(ptr, ptr, ptr)

declare i32 @vkGetPhysicalDeviceSurfaceCapabilitiesKHR(ptr, ptr, ptr)

declare i32 @vkGetPhysicalDeviceSurfaceFormatsKHR(ptr, ptr, ptr, ptr)

declare i32 @vkGetPhysicalDeviceSurfacePresentModesKHR(ptr, ptr, ptr, ptr)

declare i32 @vkCreateSwapchainKHR(ptr, ptr, ptr, ptr)

declare void @vkDestroySwapchainKHR(ptr, ptr, ptr)

declare i32 @vkGetSwapchainImagesKHR(ptr, ptr, ptr, ptr)

declare i32 @vkAcquireNextImageKHR(ptr, ptr, i64, ptr, ptr, ptr)

declare i32 @vkQueuePresentKHR(ptr, ptr)

declare i32 @vkCreateImageView(ptr, ptr, ptr, ptr)

declare void @vkDestroyImageView(ptr, ptr, ptr)

declare i32 @vkCreateRenderPass(ptr, ptr, ptr, ptr)

declare void @vkDestroyRenderPass(ptr, ptr, ptr)

declare i32 @vkCreateShaderModule(ptr, ptr, ptr, ptr)

declare void @vkDestroyShaderModule(ptr, ptr, ptr)

declare i32 @vkCreatePipelineLayout(ptr, ptr, ptr, ptr)

declare void @vkDestroyPipelineLayout(ptr, ptr, ptr)

declare i32 @vkCreateGraphicsPipelines(ptr, ptr, i32, ptr, ptr, ptr)

declare void @vkDestroyPipeline(ptr, ptr, ptr)

declare i32 @vkCreateFramebuffer(ptr, ptr, ptr, ptr)

declare void @vkDestroyFramebuffer(ptr, ptr, ptr)

declare i32 @vkCreateCommandPool(ptr, ptr, ptr, ptr)

declare void @vkDestroyCommandPool(ptr, ptr, ptr)

declare i32 @vkAllocateCommandBuffers(ptr, ptr, ptr)

declare i32 @vkBeginCommandBuffer(ptr, ptr)

declare i32 @vkEndCommandBuffer(ptr)

declare void @vkCmdBeginRenderPass(ptr, ptr, i32)

declare void @vkCmdBindPipeline(ptr, i32, ptr)

declare void @vkCmdDraw(ptr, i32, i32, i32, i32)

declare void @vkCmdEndRenderPass(ptr)

declare i32 @vkCreateSemaphore(ptr, ptr, ptr, ptr)

declare void @vkDestroySemaphore(ptr, ptr, ptr)

declare i32 @vkCreateFence(ptr, ptr, ptr, ptr)

declare void @vkDestroyFence(ptr, ptr, ptr)

declare i32 @vkWaitForFences(ptr, i32, ptr, i32, i64)

declare i32 @vkResetFences(ptr, i32, ptr)

declare i32 @vkQueueSubmit(ptr, i32, ptr, ptr)

declare ptr @fopen(ptr, ptr)

declare i32 @fclose(ptr)

declare i64 @fread(ptr, i64, i64, ptr)

declare i32 @fseek(ptr, i64, i32)

declare i64 @ftell(ptr)

declare ptr @malloc(i64)

declare void @free(ptr)

define void @main() {
entry:
  %presentInfo = alloca %vk_present_info, align 8
  %submitInfo = alloca %vk_submit_info, align 8
  %waitStage = alloca i32, align 4
  %acquireResult = alloca i32, align 4
  %imageIndex = alloca i32, align 4
  %currentFrame = alloca i32, align 4
  %sf = alloca i32, align 4
  %inFlightFence = alloca [2 x ptr], align 8
  %renderFinished = alloca [2 x ptr], align 8
  %imageAvailable = alloca [2 x ptr], align 8
  %fenceInfo = alloca %vk_fence_create_info, align 8
  %semInfo = alloca %vk_semaphore_create_info, align 8
  %renderPassBegin = alloca %vk_render_pass_begin_info, align 8
  %beginInfo = alloca %vk_command_buffer_begin_info, align 8
  %commandBuffer = alloca ptr, align 8
  %cb = alloca i32, align 4
  %clearColor = alloca %vk_clear_value, align 8
  %allocInfo = alloca %vk_command_buffer_allocate_info, align 8
  %commandBuffers = alloca ptr, align 8
  %commandPool = alloca ptr, align 8
  %poolInfo = alloca %vk_command_pool_create_info, align 8
  %framebuffer = alloca ptr, align 8
  %framebufferInfo = alloca %vk_framebuffer_create_info, align 8
  %attachments = alloca [1 x ptr], align 8
  %fb = alloca i32, align 4
  %framebuffers = alloca ptr, align 8
  %pipeline = alloca ptr, align 8
  %pipelineInfo = alloca %vk_graphics_pipeline_create_info, align 8
  %pipelineLayout = alloca ptr, align 8
  %layoutInfo = alloca %vk_pipeline_layout_create_info, align 8
  %colorBlending = alloca %vk_pipeline_color_blend_state_create_info, align 8
  %colorBlendAttachment = alloca %vk_pipeline_color_blend_attachment_state, align 8
  %multisampling = alloca %vk_pipeline_multisample_state_create_info, align 8
  %rasterizer = alloca %vk_pipeline_rasterization_state_create_info, align 8
  %viewportState = alloca %vk_pipeline_viewport_state_create_info, align 8
  %scissor = alloca %vk_rect_2d, align 8
  %viewport = alloca %vk_viewport, align 8
  %inputAssembly = alloca %vk_pipeline_input_assembly_state_create_info, align 8
  %vertexInput = alloca %vk_pipeline_vertex_input_state_create_info, align 8
  %stages = alloca [2 x %vk_pipeline_shader_stage_create_info], align 8
  %fragStage = alloca %vk_pipeline_shader_stage_create_info, align 8
  %vertStage = alloca %vk_pipeline_shader_stage_create_info, align 8
  %fragModule = alloca ptr, align 8
  %fragModuleInfo = alloca %vk_shader_module_create_info, align 8
  %vertModule = alloca ptr, align 8
  %vertModuleInfo = alloca %vk_shader_module_create_info, align 8
  %fragCode = alloca ptr, align 8
  %fragSize = alloca i64, align 8
  %fragFile = alloca ptr, align 8
  %vertCode = alloca ptr, align 8
  %vertSize = alloca i64, align 8
  %vertFile = alloca ptr, align 8
  %renderPass = alloca ptr, align 8
  %renderPassInfo = alloca %vk_render_pass_create_info, align 8
  %dependency = alloca %vk_subpass_dependency, align 8
  %subpass = alloca %vk_subpass_description, align 8
  %colorRef = alloca %vk_attachment_reference, align 8
  %colorAttachment = alloca %vk_attachment_description, align 8
  %view = alloca ptr, align 8
  %viewInfo = alloca %vk_image_view_create_info, align 8
  %vi = alloca i32, align 4
  %imageViews = alloca ptr, align 8
  %images = alloca ptr, align 8
  %swapchain = alloca ptr, align 8
  %swapInfo = alloca %vk_swapchain_create_info, align 8
  %qfIndices = alloca [2 x i32], align 4
  %imageCount = alloca i32, align 4
  %fbHeight = alloca i32, align 4
  %fbWidth = alloca i32, align 4
  %extentHeight = alloca i32, align 4
  %extentWidth = alloca i32, align 4
  %pmi = alloca i32, align 4
  %chosenPresentMode = alloca i32, align 4
  %presentModes = alloca ptr, align 8
  %presentModeCount = alloca i32, align 4
  %fi = alloca i32, align 4
  %foundFormat = alloca i32, align 4
  %chosenColorSpace = alloca i32, align 4
  %chosenFormat = alloca i32, align 4
  %formats = alloca ptr, align 8
  %formatCount = alloca i32, align 4
  %capabilities = alloca %vk_surface_capabilities, align 8
  %presentQueue = alloca ptr, align 8
  %graphicsQueue = alloca ptr, align 8
  %device = alloca ptr, align 8
  %deviceInfo = alloca %vk_device_create_info, align 8
  %deviceExtensions = alloca [1 x ptr], align 8
  %queueCreateCount = alloca i32, align 4
  %queueInfos = alloca [2 x %vk_device_queue_create_info], align 8
  %queueInfo1 = alloca %vk_device_queue_create_info, align 8
  %queueInfo0 = alloca %vk_device_queue_create_info, align 8
  %priority = alloca float, align 4
  %presentSupport = alloca i32, align 4
  %i = alloca i32, align 4
  %pFam = alloca i32, align 4
  %gFam = alloca i32, align 4
  %queueFamilies = alloca ptr, align 8
  %queueFamilyCount = alloca i32, align 4
  %candidate = alloca ptr, align 8
  %d = alloca i32, align 4
  %presentFamily = alloca i32, align 4
  %graphicsFamily = alloca i32, align 4
  %physicalDevice = alloca ptr, align 8
  %devices = alloca ptr, align 8
  %deviceCount = alloca i32, align 4
  %surface = alloca ptr, align 8
  %result = alloca i32, align 4
  %instance = alloca ptr, align 8
  %instInfo = alloca %vk_instance_create_info, align 8
  %glfwExtensions = alloca ptr, align 8
  %extCount = alloca i32, align 4
  %appInfo = alloca %vk_application_info, align 8
  %window = alloca ptr, align 8
  %calltmp = call i32 @glfwInit()
  %eqtmp = icmp eq i32 %calltmp, 0
  br i1 %eqtmp, label %then, label %else

then:                                             ; preds = %entry
  call void @tec_print_string(ptr @str)
  call void @tec_exit(i32 1)
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  call void @glfwWindowHint(i32 139265, i32 0)
  %calltmp1 = call ptr @glfwCreateWindow(i32 800, i32 600, ptr @str.1, ptr null, ptr null)
  store ptr %calltmp1, ptr %window, align 8
  %window2 = load ptr, ptr %window, align 8
  %eqtmp3 = icmp eq ptr %window2, null
  br i1 %eqtmp3, label %then4, label %else5

then4:                                            ; preds = %merge
  call void @tec_print_string(ptr @str.2)
  call void @tec_exit(i32 1)
  br label %merge6

else5:                                            ; preds = %merge
  br label %merge6

merge6:                                           ; preds = %else5, %then4
  %fieldptr = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr, align 4
  %fieldptr7 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr7, align 8
  %fieldptr8 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 2
  store ptr null, ptr %fieldptr8, align 8
  %fieldptr9 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr9, align 4
  %fieldptr10 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr10, align 8
  %fieldptr11 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr11, align 4
  %fieldptr12 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 6
  store i32 0, ptr %fieldptr12, align 4
  %fieldptr13 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr13, align 4
  %fieldptr14 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 2
  store ptr @str.3, ptr %fieldptr14, align 8
  %fieldptr15 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 3
  store i32 4194304, ptr %fieldptr15, align 4
  %fieldptr16 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 4
  store ptr @str.4, ptr %fieldptr16, align 8
  %fieldptr17 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 5
  store i32 4194304, ptr %fieldptr17, align 4
  %fieldptr18 = getelementptr %vk_application_info, ptr %appInfo, i32 0, i32 6
  store i32 4194304, ptr %fieldptr18, align 4
  store i32 0, ptr %extCount, align 4
  %calltmp19 = call ptr @glfwGetRequiredInstanceExtensions(ptr %extCount)
  store ptr %calltmp19, ptr %glfwExtensions, align 8
  %fieldptr20 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr20, align 4
  %fieldptr21 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr21, align 8
  %fieldptr22 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr22, align 4
  %fieldptr23 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr23, align 8
  %fieldptr24 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr24, align 4
  %fieldptr25 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 5
  store ptr null, ptr %fieldptr25, align 8
  %fieldptr26 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 6
  store i32 0, ptr %fieldptr26, align 4
  %fieldptr27 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 7
  store ptr null, ptr %fieldptr27, align 8
  %fieldptr28 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 0
  store i32 1, ptr %fieldptr28, align 4
  %fieldptr29 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 3
  store ptr %appInfo, ptr %fieldptr29, align 8
  %fieldptr30 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 6
  %extCount31 = load i32, ptr %extCount, align 4
  store i32 %extCount31, ptr %fieldptr30, align 4
  %fieldptr32 = getelementptr %vk_instance_create_info, ptr %instInfo, i32 0, i32 7
  %glfwExtensions33 = load ptr, ptr %glfwExtensions, align 8
  store ptr %glfwExtensions33, ptr %fieldptr32, align 8
  store i32 0, ptr %instance, align 4
  %calltmp34 = call i32 @vkCreateInstance(ptr %instInfo, ptr null, ptr %instance)
  store i32 %calltmp34, ptr %result, align 4
  %result35 = load i32, ptr %result, align 4
  %netmp = icmp ne i32 %result35, 0
  br i1 %netmp, label %then36, label %else37

then36:                                           ; preds = %merge6
  call void @tec_print_string(ptr @str.5)
  call void @tec_exit(i32 1)
  br label %merge38

else37:                                           ; preds = %merge6
  br label %merge38

merge38:                                          ; preds = %else37, %then36
  call void @tec_print_string(ptr @str.6)
  store i32 0, ptr %surface, align 4
  %instance39 = load ptr, ptr %instance, align 8
  %window40 = load ptr, ptr %window, align 8
  %calltmp41 = call i32 @glfwCreateWindowSurface(ptr %instance39, ptr %window40, ptr null, ptr %surface)
  store i32 %calltmp41, ptr %result, align 4
  %result42 = load i32, ptr %result, align 4
  %netmp43 = icmp ne i32 %result42, 0
  br i1 %netmp43, label %then44, label %else45

then44:                                           ; preds = %merge38
  call void @tec_print_string(ptr @str.7)
  call void @tec_exit(i32 1)
  br label %merge46

else45:                                           ; preds = %merge38
  br label %merge46

merge46:                                          ; preds = %else45, %then44
  call void @tec_print_string(ptr @str.8)
  store i32 0, ptr %deviceCount, align 4
  %instance47 = load ptr, ptr %instance, align 8
  %calltmp48 = call i32 @vkEnumeratePhysicalDevices(ptr %instance47, ptr %deviceCount, ptr null)
  %deviceCount49 = load i32, ptr %deviceCount, align 4
  %eqtmp50 = icmp eq i32 %deviceCount49, 0
  br i1 %eqtmp50, label %then51, label %else52

then51:                                           ; preds = %merge46
  call void @tec_print_string(ptr @str.9)
  call void @tec_exit(i32 1)
  br label %merge53

else52:                                           ; preds = %merge46
  br label %merge53

merge53:                                          ; preds = %else52, %then51
  %deviceCount54 = load i32, ptr %deviceCount, align 4
  %multmp = mul i32 %deviceCount54, 8
  %widen = sext i32 %multmp to i64
  %calltmp55 = call ptr @malloc(i64 %widen)
  store ptr %calltmp55, ptr %devices, align 8
  %instance56 = load ptr, ptr %instance, align 8
  %devices57 = load ptr, ptr %devices, align 8
  %calltmp58 = call i32 @vkEnumeratePhysicalDevices(ptr %instance56, ptr %deviceCount, ptr %devices57)
  store i32 0, ptr %physicalDevice, align 4
  store i32 -1, ptr %graphicsFamily, align 4
  store i32 -1, ptr %presentFamily, align 4
  store i32 0, ptr %d, align 4
  br label %whilecond

whilecond:                                        ; preds = %merge111, %merge53
  %d59 = load i32, ptr %d, align 4
  %deviceCount60 = load i32, ptr %deviceCount, align 4
  %lttmp = icmp slt i32 %d59, %deviceCount60
  br i1 %lttmp, label %whilebody, label %whileafter

whilebody:                                        ; preds = %whilecond
  %d61 = load i32, ptr %d, align 4
  %arrptr = load ptr, ptr %devices, align 8
  %elemptr = getelementptr ptr, ptr %arrptr, i32 %d61
  %elemval = load ptr, ptr %elemptr, align 8
  store ptr %elemval, ptr %candidate, align 8
  store i32 0, ptr %queueFamilyCount, align 4
  %candidate62 = load ptr, ptr %candidate, align 8
  call void @vkGetPhysicalDeviceQueueFamilyProperties(ptr %candidate62, ptr %queueFamilyCount, ptr null)
  %queueFamilyCount63 = load i32, ptr %queueFamilyCount, align 4
  %multmp64 = mul i32 %queueFamilyCount63, 24
  %widen65 = sext i32 %multmp64 to i64
  %calltmp66 = call ptr @malloc(i64 %widen65)
  store ptr %calltmp66, ptr %queueFamilies, align 8
  %candidate67 = load ptr, ptr %candidate, align 8
  %queueFamilies68 = load ptr, ptr %queueFamilies, align 8
  call void @vkGetPhysicalDeviceQueueFamilyProperties(ptr %candidate67, ptr %queueFamilyCount, ptr %queueFamilies68)
  store i32 -1, ptr %gFam, align 4
  store i32 -1, ptr %pFam, align 4
  store i32 0, ptr %i, align 4
  br label %whilecond69

whileafter:                                       ; preds = %whilecond
  %devices117 = load ptr, ptr %devices, align 8
  call void @free(ptr %devices117)
  %physicalDevice118 = load ptr, ptr %physicalDevice, align 8
  %eqtmp119 = icmp eq ptr %physicalDevice118, null
  br i1 %eqtmp119, label %then120, label %else121

whilecond69:                                      ; preds = %merge97, %whilebody
  %i72 = load i32, ptr %i, align 4
  %queueFamilyCount73 = load i32, ptr %queueFamilyCount, align 4
  %lttmp74 = icmp slt i32 %i72, %queueFamilyCount73
  br i1 %lttmp74, label %whilebody70, label %whileafter71

whilebody70:                                      ; preds = %whilecond69
  %gFam75 = load i32, ptr %gFam, align 4
  %eqtmp76 = icmp eq i32 %gFam75, -1
  %i77 = load i32, ptr %i, align 4
  %arrptr78 = load ptr, ptr %queueFamilies, align 8
  %elemptr79 = getelementptr %vk_queue_family_properties, ptr %arrptr78, i32 %i77
  %fieldptr80 = getelementptr %vk_queue_family_properties, ptr %elemptr79, i32 0, i32 0
  %memval = load i32, ptr %fieldptr80, align 4
  %bitandtmp = and i32 %memval, 1
  %netmp81 = icmp ne i32 %bitandtmp, 0
  %andtmp = and i1 %eqtmp76, %netmp81
  br i1 %andtmp, label %then82, label %else83

whileafter71:                                     ; preds = %whilecond69
  %queueFamilies100 = load ptr, ptr %queueFamilies, align 8
  call void @free(ptr %queueFamilies100)
  %physicalDevice101 = load ptr, ptr %physicalDevice, align 8
  %eqtmp102 = icmp eq ptr %physicalDevice101, null
  %gFam103 = load i32, ptr %gFam, align 4
  %netmp104 = icmp ne i32 %gFam103, -1
  %andtmp105 = and i1 %eqtmp102, %netmp104
  %pFam106 = load i32, ptr %pFam, align 4
  %netmp107 = icmp ne i32 %pFam106, -1
  %andtmp108 = and i1 %andtmp105, %netmp107
  br i1 %andtmp108, label %then109, label %else110

then82:                                           ; preds = %whilebody70
  %i85 = load i32, ptr %i, align 4
  store i32 %i85, ptr %gFam, align 4
  br label %merge84

else83:                                           ; preds = %whilebody70
  br label %merge84

merge84:                                          ; preds = %else83, %then82
  store i32 0, ptr %presentSupport, align 4
  %candidate86 = load ptr, ptr %candidate, align 8
  %i87 = load i32, ptr %i, align 4
  %surface88 = load ptr, ptr %surface, align 8
  %calltmp89 = call i32 @vkGetPhysicalDeviceSurfaceSupportKHR(ptr %candidate86, i32 %i87, ptr %surface88, ptr %presentSupport)
  %pFam90 = load i32, ptr %pFam, align 4
  %eqtmp91 = icmp eq i32 %pFam90, -1
  %presentSupport92 = load i32, ptr %presentSupport, align 4
  %netmp93 = icmp ne i32 %presentSupport92, 0
  %andtmp94 = and i1 %eqtmp91, %netmp93
  br i1 %andtmp94, label %then95, label %else96

then95:                                           ; preds = %merge84
  %i98 = load i32, ptr %i, align 4
  store i32 %i98, ptr %pFam, align 4
  br label %merge97

else96:                                           ; preds = %merge84
  br label %merge97

merge97:                                          ; preds = %else96, %then95
  %i99 = load i32, ptr %i, align 4
  %addtmp = add i32 %i99, 1
  store i32 %addtmp, ptr %i, align 4
  br label %whilecond69

then109:                                          ; preds = %whileafter71
  %candidate112 = load ptr, ptr %candidate, align 8
  store ptr %candidate112, ptr %physicalDevice, align 8
  %gFam113 = load i32, ptr %gFam, align 4
  store i32 %gFam113, ptr %graphicsFamily, align 4
  %pFam114 = load i32, ptr %pFam, align 4
  store i32 %pFam114, ptr %presentFamily, align 4
  br label %merge111

else110:                                          ; preds = %whileafter71
  br label %merge111

merge111:                                         ; preds = %else110, %then109
  %d115 = load i32, ptr %d, align 4
  %addtmp116 = add i32 %d115, 1
  store i32 %addtmp116, ptr %d, align 4
  br label %whilecond

then120:                                          ; preds = %whileafter
  call void @tec_print_string(ptr @str.10)
  call void @tec_exit(i32 1)
  br label %merge122

else121:                                          ; preds = %whileafter
  br label %merge122

merge122:                                         ; preds = %else121, %then120
  call void @tec_print_string(ptr @str.11)
  store float 1.000000e+00, ptr %priority, align 4
  %fieldptr123 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 0
  store i32 0, ptr %fieldptr123, align 4
  %fieldptr124 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 1
  store ptr null, ptr %fieldptr124, align 8
  %fieldptr125 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 2
  store i32 0, ptr %fieldptr125, align 4
  %fieldptr126 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 3
  store i32 0, ptr %fieldptr126, align 4
  %fieldptr127 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 4
  store i32 0, ptr %fieldptr127, align 4
  %fieldptr128 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 5
  store ptr null, ptr %fieldptr128, align 8
  %fieldptr129 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 0
  store i32 2, ptr %fieldptr129, align 4
  %fieldptr130 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 3
  %graphicsFamily131 = load i32, ptr %graphicsFamily, align 4
  store i32 %graphicsFamily131, ptr %fieldptr130, align 4
  %fieldptr132 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 4
  store i32 1, ptr %fieldptr132, align 4
  %fieldptr133 = getelementptr %vk_device_queue_create_info, ptr %queueInfo0, i32 0, i32 5
  store ptr %priority, ptr %fieldptr133, align 8
  %fieldptr134 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 0
  store i32 0, ptr %fieldptr134, align 4
  %fieldptr135 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 1
  store ptr null, ptr %fieldptr135, align 8
  %fieldptr136 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 2
  store i32 0, ptr %fieldptr136, align 4
  %fieldptr137 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 3
  store i32 0, ptr %fieldptr137, align 4
  %fieldptr138 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 4
  store i32 0, ptr %fieldptr138, align 4
  %fieldptr139 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 5
  store ptr null, ptr %fieldptr139, align 8
  %fieldptr140 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 0
  store i32 2, ptr %fieldptr140, align 4
  %fieldptr141 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 3
  %presentFamily142 = load i32, ptr %presentFamily, align 4
  store i32 %presentFamily142, ptr %fieldptr141, align 4
  %fieldptr143 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 4
  store i32 1, ptr %fieldptr143, align 4
  %fieldptr144 = getelementptr %vk_device_queue_create_info, ptr %queueInfo1, i32 0, i32 5
  store ptr %priority, ptr %fieldptr144, align 8
  %queueInfo0145 = load %vk_device_queue_create_info, ptr %queueInfo0, align 8
  %elemptr146 = getelementptr [2 x %vk_device_queue_create_info], ptr %queueInfos, i32 0, i32 0
  store %vk_device_queue_create_info %queueInfo0145, ptr %elemptr146, align 8
  %queueInfo1147 = load %vk_device_queue_create_info, ptr %queueInfo1, align 8
  %elemptr148 = getelementptr [2 x %vk_device_queue_create_info], ptr %queueInfos, i32 0, i32 1
  store %vk_device_queue_create_info %queueInfo1147, ptr %elemptr148, align 8
  store i32 1, ptr %queueCreateCount, align 4
  %presentFamily149 = load i32, ptr %presentFamily, align 4
  %graphicsFamily150 = load i32, ptr %graphicsFamily, align 4
  %netmp151 = icmp ne i32 %presentFamily149, %graphicsFamily150
  br i1 %netmp151, label %then152, label %else153

then152:                                          ; preds = %merge122
  store i32 2, ptr %queueCreateCount, align 4
  br label %merge154

else153:                                          ; preds = %merge122
  br label %merge154

merge154:                                         ; preds = %else153, %then152
  %elemptr155 = getelementptr [1 x ptr], ptr %deviceExtensions, i32 0, i32 0
  store ptr @str.12, ptr %elemptr155, align 8
  %fieldptr156 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr156, align 4
  %fieldptr157 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr157, align 8
  %fieldptr158 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr158, align 4
  %fieldptr159 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr159, align 4
  %fieldptr160 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr160, align 8
  %fieldptr161 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr161, align 4
  %fieldptr162 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr162, align 8
  %fieldptr163 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 7
  store i32 0, ptr %fieldptr163, align 4
  %fieldptr164 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 8
  store ptr null, ptr %fieldptr164, align 8
  %fieldptr165 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 9
  store ptr null, ptr %fieldptr165, align 8
  %fieldptr166 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 0
  store i32 3, ptr %fieldptr166, align 4
  %fieldptr167 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 4
  %arrayptr = getelementptr [2 x %vk_device_queue_create_info], ptr %queueInfos, i32 0, i32 0
  store ptr %arrayptr, ptr %fieldptr167, align 8
  %fieldptr168 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 3
  %queueCreateCount169 = load i32, ptr %queueCreateCount, align 4
  store i32 %queueCreateCount169, ptr %fieldptr168, align 4
  %fieldptr170 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 7
  store i32 1, ptr %fieldptr170, align 4
  %fieldptr171 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 8
  %arrayptr172 = getelementptr [1 x ptr], ptr %deviceExtensions, i32 0, i32 0
  store ptr %arrayptr172, ptr %fieldptr171, align 8
  %fieldptr173 = getelementptr %vk_device_create_info, ptr %deviceInfo, i32 0, i32 9
  store i32 0, ptr %fieldptr173, align 4
  store i32 0, ptr %device, align 4
  %physicalDevice174 = load ptr, ptr %physicalDevice, align 8
  %calltmp175 = call i32 @vkCreateDevice(ptr %physicalDevice174, ptr %deviceInfo, ptr null, ptr %device)
  store i32 %calltmp175, ptr %result, align 4
  %result176 = load i32, ptr %result, align 4
  %netmp177 = icmp ne i32 %result176, 0
  br i1 %netmp177, label %then178, label %else179

then178:                                          ; preds = %merge154
  call void @tec_print_string(ptr @str.13)
  call void @tec_exit(i32 1)
  br label %merge180

else179:                                          ; preds = %merge154
  br label %merge180

merge180:                                         ; preds = %else179, %then178
  store i32 0, ptr %graphicsQueue, align 4
  %device181 = load ptr, ptr %device, align 8
  %graphicsFamily182 = load i32, ptr %graphicsFamily, align 4
  call void @vkGetDeviceQueue(ptr %device181, i32 %graphicsFamily182, i32 0, ptr %graphicsQueue)
  store i32 0, ptr %presentQueue, align 4
  %device183 = load ptr, ptr %device, align 8
  %presentFamily184 = load i32, ptr %presentFamily, align 4
  call void @vkGetDeviceQueue(ptr %device183, i32 %presentFamily184, i32 0, ptr %presentQueue)
  call void @tec_print_string(ptr @str.14)
  %fieldptr185 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 0
  store i32 0, ptr %fieldptr185, align 4
  %fieldptr186 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 1
  store i32 0, ptr %fieldptr186, align 4
  %fieldptr187 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 2
  store %vk_extent_2d zeroinitializer, ptr %fieldptr187, align 4
  %fieldptr188 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 3
  store %vk_extent_2d zeroinitializer, ptr %fieldptr188, align 4
  %fieldptr189 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 4
  store %vk_extent_2d zeroinitializer, ptr %fieldptr189, align 4
  %fieldptr190 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 5
  store i32 0, ptr %fieldptr190, align 4
  %fieldptr191 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 6
  store i32 0, ptr %fieldptr191, align 4
  %fieldptr192 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 7
  store i32 0, ptr %fieldptr192, align 4
  %fieldptr193 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 8
  store i32 0, ptr %fieldptr193, align 4
  %fieldptr194 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 9
  store i32 0, ptr %fieldptr194, align 4
  %physicalDevice195 = load ptr, ptr %physicalDevice, align 8
  %surface196 = load ptr, ptr %surface, align 8
  %calltmp197 = call i32 @vkGetPhysicalDeviceSurfaceCapabilitiesKHR(ptr %physicalDevice195, ptr %surface196, ptr %capabilities)
  store i32 0, ptr %formatCount, align 4
  %physicalDevice198 = load ptr, ptr %physicalDevice, align 8
  %surface199 = load ptr, ptr %surface, align 8
  %calltmp200 = call i32 @vkGetPhysicalDeviceSurfaceFormatsKHR(ptr %physicalDevice198, ptr %surface199, ptr %formatCount, ptr null)
  %formatCount201 = load i32, ptr %formatCount, align 4
  %multmp202 = mul i32 %formatCount201, 8
  %widen203 = sext i32 %multmp202 to i64
  %calltmp204 = call ptr @malloc(i64 %widen203)
  store ptr %calltmp204, ptr %formats, align 8
  %physicalDevice205 = load ptr, ptr %physicalDevice, align 8
  %surface206 = load ptr, ptr %surface, align 8
  %formats207 = load ptr, ptr %formats, align 8
  %calltmp208 = call i32 @vkGetPhysicalDeviceSurfaceFormatsKHR(ptr %physicalDevice205, ptr %surface206, ptr %formatCount, ptr %formats207)
  %arrptr209 = load ptr, ptr %formats, align 8
  %elemptr210 = getelementptr %vk_surface_format, ptr %arrptr209, i32 0
  %fieldptr211 = getelementptr %vk_surface_format, ptr %elemptr210, i32 0, i32 0
  %memval212 = load i32, ptr %fieldptr211, align 4
  store i32 %memval212, ptr %chosenFormat, align 4
  %arrptr213 = load ptr, ptr %formats, align 8
  %elemptr214 = getelementptr %vk_surface_format, ptr %arrptr213, i32 0
  %fieldptr215 = getelementptr %vk_surface_format, ptr %elemptr214, i32 0, i32 1
  %memval216 = load i32, ptr %fieldptr215, align 4
  store i32 %memval216, ptr %chosenColorSpace, align 4
  store i32 0, ptr %foundFormat, align 4
  store i32 0, ptr %fi, align 4
  br label %whilecond217

whilecond217:                                     ; preds = %merge241, %merge180
  %fi220 = load i32, ptr %fi, align 4
  %formatCount221 = load i32, ptr %formatCount, align 4
  %lttmp222 = icmp slt i32 %fi220, %formatCount221
  br i1 %lttmp222, label %whilebody218, label %whileafter219

whilebody218:                                     ; preds = %whilecond217
  %foundFormat223 = load i32, ptr %foundFormat, align 4
  %eqtmp224 = icmp eq i32 %foundFormat223, 0
  %fi225 = load i32, ptr %fi, align 4
  %arrptr226 = load ptr, ptr %formats, align 8
  %elemptr227 = getelementptr %vk_surface_format, ptr %arrptr226, i32 %fi225
  %fieldptr228 = getelementptr %vk_surface_format, ptr %elemptr227, i32 0, i32 0
  %memval229 = load i32, ptr %fieldptr228, align 4
  %eqtmp230 = icmp eq i32 %memval229, 50
  %andtmp231 = and i1 %eqtmp224, %eqtmp230
  %fi232 = load i32, ptr %fi, align 4
  %arrptr233 = load ptr, ptr %formats, align 8
  %elemptr234 = getelementptr %vk_surface_format, ptr %arrptr233, i32 %fi232
  %fieldptr235 = getelementptr %vk_surface_format, ptr %elemptr234, i32 0, i32 1
  %memval236 = load i32, ptr %fieldptr235, align 4
  %eqtmp237 = icmp eq i32 %memval236, 0
  %andtmp238 = and i1 %andtmp231, %eqtmp237
  br i1 %andtmp238, label %then239, label %else240

whileafter219:                                    ; preds = %whilecond217
  %formats254 = load ptr, ptr %formats, align 8
  call void @free(ptr %formats254)
  store i32 0, ptr %presentModeCount, align 4
  %physicalDevice255 = load ptr, ptr %physicalDevice, align 8
  %surface256 = load ptr, ptr %surface, align 8
  %calltmp257 = call i32 @vkGetPhysicalDeviceSurfacePresentModesKHR(ptr %physicalDevice255, ptr %surface256, ptr %presentModeCount, ptr null)
  %presentModeCount258 = load i32, ptr %presentModeCount, align 4
  %multmp259 = mul i32 %presentModeCount258, 4
  %widen260 = sext i32 %multmp259 to i64
  %calltmp261 = call ptr @malloc(i64 %widen260)
  store ptr %calltmp261, ptr %presentModes, align 8
  %physicalDevice262 = load ptr, ptr %physicalDevice, align 8
  %surface263 = load ptr, ptr %surface, align 8
  %presentModes264 = load ptr, ptr %presentModes, align 8
  %calltmp265 = call i32 @vkGetPhysicalDeviceSurfacePresentModesKHR(ptr %physicalDevice262, ptr %surface263, ptr %presentModeCount, ptr %presentModes264)
  store i32 2, ptr %chosenPresentMode, align 4
  store i32 0, ptr %pmi, align 4
  br label %whilecond266

then239:                                          ; preds = %whilebody218
  %fi242 = load i32, ptr %fi, align 4
  %arrptr243 = load ptr, ptr %formats, align 8
  %elemptr244 = getelementptr %vk_surface_format, ptr %arrptr243, i32 %fi242
  %fieldptr245 = getelementptr %vk_surface_format, ptr %elemptr244, i32 0, i32 0
  %memval246 = load i32, ptr %fieldptr245, align 4
  store i32 %memval246, ptr %chosenFormat, align 4
  %fi247 = load i32, ptr %fi, align 4
  %arrptr248 = load ptr, ptr %formats, align 8
  %elemptr249 = getelementptr %vk_surface_format, ptr %arrptr248, i32 %fi247
  %fieldptr250 = getelementptr %vk_surface_format, ptr %elemptr249, i32 0, i32 1
  %memval251 = load i32, ptr %fieldptr250, align 4
  store i32 %memval251, ptr %chosenColorSpace, align 4
  store i32 1, ptr %foundFormat, align 4
  br label %merge241

else240:                                          ; preds = %whilebody218
  br label %merge241

merge241:                                         ; preds = %else240, %then239
  %fi252 = load i32, ptr %fi, align 4
  %addtmp253 = add i32 %fi252, 1
  store i32 %addtmp253, ptr %fi, align 4
  br label %whilecond217

whilecond266:                                     ; preds = %merge279, %whileafter219
  %pmi269 = load i32, ptr %pmi, align 4
  %presentModeCount270 = load i32, ptr %presentModeCount, align 4
  %lttmp271 = icmp slt i32 %pmi269, %presentModeCount270
  br i1 %lttmp271, label %whilebody267, label %whileafter268

whilebody267:                                     ; preds = %whilecond266
  %pmi272 = load i32, ptr %pmi, align 4
  %arrptr273 = load ptr, ptr %presentModes, align 8
  %elemptr274 = getelementptr i32, ptr %arrptr273, i32 %pmi272
  %elemval275 = load i32, ptr %elemptr274, align 4
  %eqtmp276 = icmp eq i32 %elemval275, 1
  br i1 %eqtmp276, label %then277, label %else278

whileafter268:                                    ; preds = %whilecond266
  %presentModes282 = load ptr, ptr %presentModes, align 8
  call void @free(ptr %presentModes282)
  %fieldptr283 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 2
  %fieldptr284 = getelementptr %vk_extent_2d, ptr %fieldptr283, i32 0, i32 0
  %memval285 = load i32, ptr %fieldptr284, align 4
  store i32 %memval285, ptr %extentWidth, align 4
  %fieldptr286 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 2
  %fieldptr287 = getelementptr %vk_extent_2d, ptr %fieldptr286, i32 0, i32 1
  %memval288 = load i32, ptr %fieldptr287, align 4
  store i32 %memval288, ptr %extentHeight, align 4
  %extentWidth289 = load i32, ptr %extentWidth, align 4
  %eqtmp290 = icmp eq i32 %extentWidth289, -1
  br i1 %eqtmp290, label %then291, label %else292

then277:                                          ; preds = %whilebody267
  store i32 1, ptr %chosenPresentMode, align 4
  br label %merge279

else278:                                          ; preds = %whilebody267
  br label %merge279

merge279:                                         ; preds = %else278, %then277
  %pmi280 = load i32, ptr %pmi, align 4
  %addtmp281 = add i32 %pmi280, 1
  store i32 %addtmp281, ptr %pmi, align 4
  br label %whilecond266

then291:                                          ; preds = %whileafter268
  store i32 0, ptr %fbWidth, align 4
  store i32 0, ptr %fbHeight, align 4
  %window294 = load ptr, ptr %window, align 8
  call void @glfwGetFramebufferSize(ptr %window294, ptr %fbWidth, ptr %fbHeight)
  %fbWidth295 = load i32, ptr %fbWidth, align 4
  store i32 %fbWidth295, ptr %extentWidth, align 4
  %fbHeight296 = load i32, ptr %fbHeight, align 4
  store i32 %fbHeight296, ptr %extentHeight, align 4
  br label %merge293

else292:                                          ; preds = %whileafter268
  br label %merge293

merge293:                                         ; preds = %else292, %then291
  %fieldptr297 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 0
  %memval298 = load i32, ptr %fieldptr297, align 4
  %addtmp299 = add i32 %memval298, 1
  store i32 %addtmp299, ptr %imageCount, align 4
  %fieldptr300 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 1
  %memval301 = load i32, ptr %fieldptr300, align 4
  %gttmp = icmp sgt i32 %memval301, 0
  %imageCount302 = load i32, ptr %imageCount, align 4
  %fieldptr303 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 1
  %memval304 = load i32, ptr %fieldptr303, align 4
  %gttmp305 = icmp sgt i32 %imageCount302, %memval304
  %andtmp306 = and i1 %gttmp, %gttmp305
  br i1 %andtmp306, label %then307, label %else308

then307:                                          ; preds = %merge293
  %fieldptr310 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 1
  %memval311 = load i32, ptr %fieldptr310, align 4
  store i32 %memval311, ptr %imageCount, align 4
  br label %merge309

else308:                                          ; preds = %merge293
  br label %merge309

merge309:                                         ; preds = %else308, %then307
  %graphicsFamily312 = load i32, ptr %graphicsFamily, align 4
  %elemptr313 = getelementptr [2 x i32], ptr %qfIndices, i32 0, i32 0
  store i32 %graphicsFamily312, ptr %elemptr313, align 4
  %presentFamily314 = load i32, ptr %presentFamily, align 4
  %elemptr315 = getelementptr [2 x i32], ptr %qfIndices, i32 0, i32 1
  store i32 %presentFamily314, ptr %elemptr315, align 4
  %fieldptr316 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr316, align 4
  %fieldptr317 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr317, align 8
  %fieldptr318 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr318, align 4
  %fieldptr319 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr319, align 8
  %fieldptr320 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr320, align 4
  %fieldptr321 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr321, align 4
  %fieldptr322 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 6
  store i32 0, ptr %fieldptr322, align 4
  %fieldptr323 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 7
  store %vk_extent_2d zeroinitializer, ptr %fieldptr323, align 4
  %fieldptr324 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 8
  store i32 0, ptr %fieldptr324, align 4
  %fieldptr325 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 9
  store i32 0, ptr %fieldptr325, align 4
  %fieldptr326 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 10
  store i32 0, ptr %fieldptr326, align 4
  %fieldptr327 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 11
  store i32 0, ptr %fieldptr327, align 4
  %fieldptr328 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 12
  store ptr null, ptr %fieldptr328, align 8
  %fieldptr329 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 13
  store i32 0, ptr %fieldptr329, align 4
  %fieldptr330 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 14
  store i32 0, ptr %fieldptr330, align 4
  %fieldptr331 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 15
  store i32 0, ptr %fieldptr331, align 4
  %fieldptr332 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 16
  store i32 0, ptr %fieldptr332, align 4
  %fieldptr333 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 17
  store ptr null, ptr %fieldptr333, align 8
  %fieldptr334 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 0
  store i32 1000001000, ptr %fieldptr334, align 4
  %fieldptr335 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 3
  %surface336 = load ptr, ptr %surface, align 8
  store ptr %surface336, ptr %fieldptr335, align 8
  %fieldptr337 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 4
  %imageCount338 = load i32, ptr %imageCount, align 4
  store i32 %imageCount338, ptr %fieldptr337, align 4
  %fieldptr339 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 5
  %chosenFormat340 = load i32, ptr %chosenFormat, align 4
  store i32 %chosenFormat340, ptr %fieldptr339, align 4
  %fieldptr341 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 6
  %chosenColorSpace342 = load i32, ptr %chosenColorSpace, align 4
  store i32 %chosenColorSpace342, ptr %fieldptr341, align 4
  %fieldptr343 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 7
  %fieldptr344 = getelementptr %vk_extent_2d, ptr %fieldptr343, i32 0, i32 0
  %extentWidth345 = load i32, ptr %extentWidth, align 4
  store i32 %extentWidth345, ptr %fieldptr344, align 4
  %fieldptr346 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 7
  %fieldptr347 = getelementptr %vk_extent_2d, ptr %fieldptr346, i32 0, i32 1
  %extentHeight348 = load i32, ptr %extentHeight, align 4
  store i32 %extentHeight348, ptr %fieldptr347, align 4
  %fieldptr349 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 8
  store i32 1, ptr %fieldptr349, align 4
  %fieldptr350 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 9
  store i32 16, ptr %fieldptr350, align 4
  %graphicsFamily351 = load i32, ptr %graphicsFamily, align 4
  %presentFamily352 = load i32, ptr %presentFamily, align 4
  %netmp353 = icmp ne i32 %graphicsFamily351, %presentFamily352
  br i1 %netmp353, label %then354, label %else355

then354:                                          ; preds = %merge309
  %fieldptr357 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 10
  store i32 1, ptr %fieldptr357, align 4
  %fieldptr358 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 11
  store i32 2, ptr %fieldptr358, align 4
  %fieldptr359 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 12
  %arrayptr360 = getelementptr [2 x i32], ptr %qfIndices, i32 0, i32 0
  store ptr %arrayptr360, ptr %fieldptr359, align 8
  br label %merge356

else355:                                          ; preds = %merge309
  %fieldptr361 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 10
  store i32 0, ptr %fieldptr361, align 4
  br label %merge356

merge356:                                         ; preds = %else355, %then354
  %fieldptr362 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 13
  %fieldptr363 = getelementptr %vk_surface_capabilities, ptr %capabilities, i32 0, i32 7
  %memval364 = load i32, ptr %fieldptr363, align 4
  store i32 %memval364, ptr %fieldptr362, align 4
  %fieldptr365 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 14
  store i32 1, ptr %fieldptr365, align 4
  %fieldptr366 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 15
  %chosenPresentMode367 = load i32, ptr %chosenPresentMode, align 4
  store i32 %chosenPresentMode367, ptr %fieldptr366, align 4
  %fieldptr368 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 16
  store i32 1, ptr %fieldptr368, align 4
  %fieldptr369 = getelementptr %vk_swapchain_create_info, ptr %swapInfo, i32 0, i32 17
  store i32 0, ptr %fieldptr369, align 4
  store i32 0, ptr %swapchain, align 4
  %device370 = load ptr, ptr %device, align 8
  %calltmp371 = call i32 @vkCreateSwapchainKHR(ptr %device370, ptr %swapInfo, ptr null, ptr %swapchain)
  store i32 %calltmp371, ptr %result, align 4
  %result372 = load i32, ptr %result, align 4
  %netmp373 = icmp ne i32 %result372, 0
  br i1 %netmp373, label %then374, label %else375

then374:                                          ; preds = %merge356
  call void @tec_print_string(ptr @str.15)
  call void @tec_exit(i32 1)
  br label %merge376

else375:                                          ; preds = %merge356
  br label %merge376

merge376:                                         ; preds = %else375, %then374
  call void @tec_print_string(ptr @str.16)
  %device377 = load ptr, ptr %device, align 8
  %swapchain378 = load ptr, ptr %swapchain, align 8
  %calltmp379 = call i32 @vkGetSwapchainImagesKHR(ptr %device377, ptr %swapchain378, ptr %imageCount, ptr null)
  %imageCount380 = load i32, ptr %imageCount, align 4
  %multmp381 = mul i32 %imageCount380, 8
  %widen382 = sext i32 %multmp381 to i64
  %calltmp383 = call ptr @malloc(i64 %widen382)
  store ptr %calltmp383, ptr %images, align 8
  %device384 = load ptr, ptr %device, align 8
  %swapchain385 = load ptr, ptr %swapchain, align 8
  %images386 = load ptr, ptr %images, align 8
  %calltmp387 = call i32 @vkGetSwapchainImagesKHR(ptr %device384, ptr %swapchain385, ptr %imageCount, ptr %images386)
  %imageCount388 = load i32, ptr %imageCount, align 4
  %multmp389 = mul i32 %imageCount388, 8
  %widen390 = sext i32 %multmp389 to i64
  %calltmp391 = call ptr @malloc(i64 %widen390)
  store ptr %calltmp391, ptr %imageViews, align 8
  store i32 0, ptr %vi, align 4
  br label %whilecond392

whilecond392:                                     ; preds = %whilebody393, %merge376
  %vi395 = load i32, ptr %vi, align 4
  %imageCount396 = load i32, ptr %imageCount, align 4
  %lttmp397 = icmp slt i32 %vi395, %imageCount396
  br i1 %lttmp397, label %whilebody393, label %whileafter394

whilebody393:                                     ; preds = %whilecond392
  %fieldptr398 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr398, align 4
  %fieldptr399 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr399, align 8
  %fieldptr400 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr400, align 4
  %fieldptr401 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr401, align 8
  %fieldptr402 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr402, align 4
  %fieldptr403 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr403, align 4
  %fieldptr404 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 6
  store %vk_component_mapping zeroinitializer, ptr %fieldptr404, align 4
  %fieldptr405 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  store %vk_image_subresource_range zeroinitializer, ptr %fieldptr405, align 4
  %fieldptr406 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 0
  store i32 15, ptr %fieldptr406, align 4
  %fieldptr407 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 3
  %vi408 = load i32, ptr %vi, align 4
  %arrptr409 = load ptr, ptr %images, align 8
  %elemptr410 = getelementptr ptr, ptr %arrptr409, i32 %vi408
  %elemval411 = load ptr, ptr %elemptr410, align 8
  store ptr %elemval411, ptr %fieldptr407, align 8
  %fieldptr412 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 4
  store i32 1, ptr %fieldptr412, align 4
  %fieldptr413 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 5
  %chosenFormat414 = load i32, ptr %chosenFormat, align 4
  store i32 %chosenFormat414, ptr %fieldptr413, align 4
  %fieldptr415 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 6
  %fieldptr416 = getelementptr %vk_component_mapping, ptr %fieldptr415, i32 0, i32 0
  store i32 0, ptr %fieldptr416, align 4
  %fieldptr417 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 6
  %fieldptr418 = getelementptr %vk_component_mapping, ptr %fieldptr417, i32 0, i32 1
  store i32 0, ptr %fieldptr418, align 4
  %fieldptr419 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 6
  %fieldptr420 = getelementptr %vk_component_mapping, ptr %fieldptr419, i32 0, i32 2
  store i32 0, ptr %fieldptr420, align 4
  %fieldptr421 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 6
  %fieldptr422 = getelementptr %vk_component_mapping, ptr %fieldptr421, i32 0, i32 3
  store i32 0, ptr %fieldptr422, align 4
  %fieldptr423 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  %fieldptr424 = getelementptr %vk_image_subresource_range, ptr %fieldptr423, i32 0, i32 0
  store i32 1, ptr %fieldptr424, align 4
  %fieldptr425 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  %fieldptr426 = getelementptr %vk_image_subresource_range, ptr %fieldptr425, i32 0, i32 1
  store i32 0, ptr %fieldptr426, align 4
  %fieldptr427 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  %fieldptr428 = getelementptr %vk_image_subresource_range, ptr %fieldptr427, i32 0, i32 2
  store i32 1, ptr %fieldptr428, align 4
  %fieldptr429 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  %fieldptr430 = getelementptr %vk_image_subresource_range, ptr %fieldptr429, i32 0, i32 3
  store i32 0, ptr %fieldptr430, align 4
  %fieldptr431 = getelementptr %vk_image_view_create_info, ptr %viewInfo, i32 0, i32 7
  %fieldptr432 = getelementptr %vk_image_subresource_range, ptr %fieldptr431, i32 0, i32 4
  store i32 1, ptr %fieldptr432, align 4
  store i32 0, ptr %view, align 4
  %device433 = load ptr, ptr %device, align 8
  %calltmp434 = call i32 @vkCreateImageView(ptr %device433, ptr %viewInfo, ptr null, ptr %view)
  %vi435 = load i32, ptr %vi, align 4
  %view436 = load ptr, ptr %view, align 8
  %arrptr437 = load ptr, ptr %imageViews, align 8
  %elemptr438 = getelementptr ptr, ptr %arrptr437, i32 %vi435
  store ptr %view436, ptr %elemptr438, align 8
  %vi439 = load i32, ptr %vi, align 4
  %addtmp440 = add i32 %vi439, 1
  store i32 %addtmp440, ptr %vi, align 4
  br label %whilecond392

whileafter394:                                    ; preds = %whilecond392
  call void @tec_print_string(ptr @str.17)
  %fieldptr441 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 0
  store i32 0, ptr %fieldptr441, align 4
  %fieldptr442 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 1
  store i32 0, ptr %fieldptr442, align 4
  %fieldptr443 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 2
  store i32 0, ptr %fieldptr443, align 4
  %fieldptr444 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 3
  store i32 0, ptr %fieldptr444, align 4
  %fieldptr445 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 4
  store i32 0, ptr %fieldptr445, align 4
  %fieldptr446 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 5
  store i32 0, ptr %fieldptr446, align 4
  %fieldptr447 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 6
  store i32 0, ptr %fieldptr447, align 4
  %fieldptr448 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 7
  store i32 0, ptr %fieldptr448, align 4
  %fieldptr449 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 8
  store i32 0, ptr %fieldptr449, align 4
  %fieldptr450 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 1
  %chosenFormat451 = load i32, ptr %chosenFormat, align 4
  store i32 %chosenFormat451, ptr %fieldptr450, align 4
  %fieldptr452 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 2
  store i32 1, ptr %fieldptr452, align 4
  %fieldptr453 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 3
  store i32 1, ptr %fieldptr453, align 4
  %fieldptr454 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 4
  store i32 0, ptr %fieldptr454, align 4
  %fieldptr455 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 5
  store i32 2, ptr %fieldptr455, align 4
  %fieldptr456 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 6
  store i32 1, ptr %fieldptr456, align 4
  %fieldptr457 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 7
  store i32 0, ptr %fieldptr457, align 4
  %fieldptr458 = getelementptr %vk_attachment_description, ptr %colorAttachment, i32 0, i32 8
  store i32 1000001002, ptr %fieldptr458, align 4
  %fieldptr459 = getelementptr %vk_attachment_reference, ptr %colorRef, i32 0, i32 0
  store i32 0, ptr %fieldptr459, align 4
  %fieldptr460 = getelementptr %vk_attachment_reference, ptr %colorRef, i32 0, i32 1
  store i32 0, ptr %fieldptr460, align 4
  %fieldptr461 = getelementptr %vk_attachment_reference, ptr %colorRef, i32 0, i32 0
  store i32 0, ptr %fieldptr461, align 4
  %fieldptr462 = getelementptr %vk_attachment_reference, ptr %colorRef, i32 0, i32 1
  store i32 2, ptr %fieldptr462, align 4
  %fieldptr463 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 0
  store i32 0, ptr %fieldptr463, align 4
  %fieldptr464 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 1
  store i32 0, ptr %fieldptr464, align 4
  %fieldptr465 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 2
  store i32 0, ptr %fieldptr465, align 4
  %fieldptr466 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 3
  store ptr null, ptr %fieldptr466, align 8
  %fieldptr467 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 4
  store i32 0, ptr %fieldptr467, align 4
  %fieldptr468 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 5
  store ptr null, ptr %fieldptr468, align 8
  %fieldptr469 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 6
  store ptr null, ptr %fieldptr469, align 8
  %fieldptr470 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 7
  store ptr null, ptr %fieldptr470, align 8
  %fieldptr471 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 8
  store i32 0, ptr %fieldptr471, align 4
  %fieldptr472 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 9
  store ptr null, ptr %fieldptr472, align 8
  %fieldptr473 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 1
  store i32 0, ptr %fieldptr473, align 4
  %fieldptr474 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 4
  store i32 1, ptr %fieldptr474, align 4
  %fieldptr475 = getelementptr %vk_subpass_description, ptr %subpass, i32 0, i32 5
  store ptr %colorRef, ptr %fieldptr475, align 8
  %fieldptr476 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 0
  store i32 0, ptr %fieldptr476, align 4
  %fieldptr477 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 1
  store i32 0, ptr %fieldptr477, align 4
  %fieldptr478 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 2
  store i32 0, ptr %fieldptr478, align 4
  %fieldptr479 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 3
  store i32 0, ptr %fieldptr479, align 4
  %fieldptr480 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 4
  store i32 0, ptr %fieldptr480, align 4
  %fieldptr481 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 5
  store i32 0, ptr %fieldptr481, align 4
  %fieldptr482 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 6
  store i32 0, ptr %fieldptr482, align 4
  %fieldptr483 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 0
  store i32 -1, ptr %fieldptr483, align 4
  %fieldptr484 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 1
  store i32 0, ptr %fieldptr484, align 4
  %fieldptr485 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 2
  store i32 1024, ptr %fieldptr485, align 4
  %fieldptr486 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 4
  store i32 0, ptr %fieldptr486, align 4
  %fieldptr487 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 3
  store i32 1024, ptr %fieldptr487, align 4
  %fieldptr488 = getelementptr %vk_subpass_dependency, ptr %dependency, i32 0, i32 5
  store i32 256, ptr %fieldptr488, align 4
  %fieldptr489 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr489, align 4
  %fieldptr490 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr490, align 8
  %fieldptr491 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr491, align 4
  %fieldptr492 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr492, align 4
  %fieldptr493 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr493, align 8
  %fieldptr494 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr494, align 4
  %fieldptr495 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr495, align 8
  %fieldptr496 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 7
  store i32 0, ptr %fieldptr496, align 4
  %fieldptr497 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 8
  store ptr null, ptr %fieldptr497, align 8
  %fieldptr498 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 0
  store i32 38, ptr %fieldptr498, align 4
  %fieldptr499 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 3
  store i32 1, ptr %fieldptr499, align 4
  %fieldptr500 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 4
  store ptr %colorAttachment, ptr %fieldptr500, align 8
  %fieldptr501 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 5
  store i32 1, ptr %fieldptr501, align 4
  %fieldptr502 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 6
  store ptr %subpass, ptr %fieldptr502, align 8
  %fieldptr503 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 7
  store i32 1, ptr %fieldptr503, align 4
  %fieldptr504 = getelementptr %vk_render_pass_create_info, ptr %renderPassInfo, i32 0, i32 8
  store ptr %dependency, ptr %fieldptr504, align 8
  store i32 0, ptr %renderPass, align 4
  %device505 = load ptr, ptr %device, align 8
  %calltmp506 = call i32 @vkCreateRenderPass(ptr %device505, ptr %renderPassInfo, ptr null, ptr %renderPass)
  store i32 %calltmp506, ptr %result, align 4
  %result507 = load i32, ptr %result, align 4
  %netmp508 = icmp ne i32 %result507, 0
  br i1 %netmp508, label %then509, label %else510

then509:                                          ; preds = %whileafter394
  call void @tec_print_string(ptr @str.18)
  call void @tec_exit(i32 1)
  br label %merge511

else510:                                          ; preds = %whileafter394
  br label %merge511

merge511:                                         ; preds = %else510, %then509
  call void @tec_print_string(ptr @str.19)
  %calltmp512 = call ptr @fopen(ptr @str.20, ptr @str.21)
  store ptr %calltmp512, ptr %vertFile, align 8
  %vertFile513 = load ptr, ptr %vertFile, align 8
  %calltmp514 = call i32 @fseek(ptr %vertFile513, i64 0, i32 2)
  %vertFile515 = load ptr, ptr %vertFile, align 8
  %calltmp516 = call i64 @ftell(ptr %vertFile515)
  store i64 %calltmp516, ptr %vertSize, align 4
  %vertFile517 = load ptr, ptr %vertFile, align 8
  %calltmp518 = call i32 @fseek(ptr %vertFile517, i64 0, i32 0)
  %vertSize519 = load i64, ptr %vertSize, align 4
  %calltmp520 = call ptr @malloc(i64 %vertSize519)
  store ptr %calltmp520, ptr %vertCode, align 8
  %vertCode521 = load ptr, ptr %vertCode, align 8
  %vertSize522 = load i64, ptr %vertSize, align 4
  %vertFile523 = load ptr, ptr %vertFile, align 8
  %calltmp524 = call i64 @fread(ptr %vertCode521, i64 1, i64 %vertSize522, ptr %vertFile523)
  %vertFile525 = load ptr, ptr %vertFile, align 8
  %calltmp526 = call i32 @fclose(ptr %vertFile525)
  %calltmp527 = call ptr @fopen(ptr @str.22, ptr @str.23)
  store ptr %calltmp527, ptr %fragFile, align 8
  %fragFile528 = load ptr, ptr %fragFile, align 8
  %calltmp529 = call i32 @fseek(ptr %fragFile528, i64 0, i32 2)
  %fragFile530 = load ptr, ptr %fragFile, align 8
  %calltmp531 = call i64 @ftell(ptr %fragFile530)
  store i64 %calltmp531, ptr %fragSize, align 4
  %fragFile532 = load ptr, ptr %fragFile, align 8
  %calltmp533 = call i32 @fseek(ptr %fragFile532, i64 0, i32 0)
  %fragSize534 = load i64, ptr %fragSize, align 4
  %calltmp535 = call ptr @malloc(i64 %fragSize534)
  store ptr %calltmp535, ptr %fragCode, align 8
  %fragCode536 = load ptr, ptr %fragCode, align 8
  %fragSize537 = load i64, ptr %fragSize, align 4
  %fragFile538 = load ptr, ptr %fragFile, align 8
  %calltmp539 = call i64 @fread(ptr %fragCode536, i64 1, i64 %fragSize537, ptr %fragFile538)
  %fragFile540 = load ptr, ptr %fragFile, align 8
  %calltmp541 = call i32 @fclose(ptr %fragFile540)
  %fieldptr542 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr542, align 4
  %fieldptr543 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr543, align 8
  %fieldptr544 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr544, align 4
  %fieldptr545 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 3
  store i64 0, ptr %fieldptr545, align 4
  %fieldptr546 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr546, align 8
  %fieldptr547 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 0
  store i32 16, ptr %fieldptr547, align 4
  %fieldptr548 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 3
  %vertSize549 = load i64, ptr %vertSize, align 4
  store i64 %vertSize549, ptr %fieldptr548, align 4
  %fieldptr550 = getelementptr %vk_shader_module_create_info, ptr %vertModuleInfo, i32 0, i32 4
  %vertCode551 = load ptr, ptr %vertCode, align 8
  store ptr %vertCode551, ptr %fieldptr550, align 8
  store i32 0, ptr %vertModule, align 4
  %device552 = load ptr, ptr %device, align 8
  %calltmp553 = call i32 @vkCreateShaderModule(ptr %device552, ptr %vertModuleInfo, ptr null, ptr %vertModule)
  %fieldptr554 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr554, align 4
  %fieldptr555 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr555, align 8
  %fieldptr556 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr556, align 4
  %fieldptr557 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 3
  store i64 0, ptr %fieldptr557, align 4
  %fieldptr558 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr558, align 8
  %fieldptr559 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 0
  store i32 16, ptr %fieldptr559, align 4
  %fieldptr560 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 3
  %fragSize561 = load i64, ptr %fragSize, align 4
  store i64 %fragSize561, ptr %fieldptr560, align 4
  %fieldptr562 = getelementptr %vk_shader_module_create_info, ptr %fragModuleInfo, i32 0, i32 4
  %fragCode563 = load ptr, ptr %fragCode, align 8
  store ptr %fragCode563, ptr %fieldptr562, align 8
  store i32 0, ptr %fragModule, align 4
  %device564 = load ptr, ptr %device, align 8
  %calltmp565 = call i32 @vkCreateShaderModule(ptr %device564, ptr %fragModuleInfo, ptr null, ptr %fragModule)
  %vertCode566 = load ptr, ptr %vertCode, align 8
  call void @free(ptr %vertCode566)
  %fragCode567 = load ptr, ptr %fragCode, align 8
  call void @free(ptr %fragCode567)
  %vertModule568 = load ptr, ptr %vertModule, align 8
  %eqtmp569 = icmp eq ptr %vertModule568, null
  %fragModule570 = load ptr, ptr %fragModule, align 8
  %eqtmp571 = icmp eq ptr %fragModule570, null
  %ortmp = or i1 %eqtmp569, %eqtmp571
  br i1 %ortmp, label %then572, label %else573

then572:                                          ; preds = %merge511
  call void @tec_print_string(ptr @str.24)
  call void @tec_exit(i32 1)
  br label %merge574

else573:                                          ; preds = %merge511
  br label %merge574

merge574:                                         ; preds = %else573, %then572
  call void @tec_print_string(ptr @str.25)
  %fieldptr575 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 0
  store i32 0, ptr %fieldptr575, align 4
  %fieldptr576 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 1
  store ptr null, ptr %fieldptr576, align 8
  %fieldptr577 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 2
  store i32 0, ptr %fieldptr577, align 4
  %fieldptr578 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 3
  store i32 0, ptr %fieldptr578, align 4
  %fieldptr579 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 4
  store ptr null, ptr %fieldptr579, align 8
  %fieldptr580 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 5
  store ptr null, ptr %fieldptr580, align 8
  %fieldptr581 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 6
  store ptr null, ptr %fieldptr581, align 8
  %fieldptr582 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 0
  store i32 18, ptr %fieldptr582, align 4
  %fieldptr583 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 3
  store i32 1, ptr %fieldptr583, align 4
  %fieldptr584 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 4
  %vertModule585 = load ptr, ptr %vertModule, align 8
  store ptr %vertModule585, ptr %fieldptr584, align 8
  %fieldptr586 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %vertStage, i32 0, i32 5
  store ptr @str.26, ptr %fieldptr586, align 8
  %fieldptr587 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 0
  store i32 0, ptr %fieldptr587, align 4
  %fieldptr588 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 1
  store ptr null, ptr %fieldptr588, align 8
  %fieldptr589 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 2
  store i32 0, ptr %fieldptr589, align 4
  %fieldptr590 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 3
  store i32 0, ptr %fieldptr590, align 4
  %fieldptr591 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 4
  store ptr null, ptr %fieldptr591, align 8
  %fieldptr592 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 5
  store ptr null, ptr %fieldptr592, align 8
  %fieldptr593 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 6
  store ptr null, ptr %fieldptr593, align 8
  %fieldptr594 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 0
  store i32 18, ptr %fieldptr594, align 4
  %fieldptr595 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 3
  store i32 16, ptr %fieldptr595, align 4
  %fieldptr596 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 4
  %fragModule597 = load ptr, ptr %fragModule, align 8
  store ptr %fragModule597, ptr %fieldptr596, align 8
  %fieldptr598 = getelementptr %vk_pipeline_shader_stage_create_info, ptr %fragStage, i32 0, i32 5
  store ptr @str.27, ptr %fieldptr598, align 8
  %vertStage599 = load %vk_pipeline_shader_stage_create_info, ptr %vertStage, align 8
  %elemptr600 = getelementptr [2 x %vk_pipeline_shader_stage_create_info], ptr %stages, i32 0, i32 0
  store %vk_pipeline_shader_stage_create_info %vertStage599, ptr %elemptr600, align 8
  %fragStage601 = load %vk_pipeline_shader_stage_create_info, ptr %fragStage, align 8
  %elemptr602 = getelementptr [2 x %vk_pipeline_shader_stage_create_info], ptr %stages, i32 0, i32 1
  store %vk_pipeline_shader_stage_create_info %fragStage601, ptr %elemptr602, align 8
  %fieldptr603 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 0
  store i32 0, ptr %fieldptr603, align 4
  %fieldptr604 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 1
  store ptr null, ptr %fieldptr604, align 8
  %fieldptr605 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 2
  store i32 0, ptr %fieldptr605, align 4
  %fieldptr606 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 3
  store i32 0, ptr %fieldptr606, align 4
  %fieldptr607 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 4
  store ptr null, ptr %fieldptr607, align 8
  %fieldptr608 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 5
  store i32 0, ptr %fieldptr608, align 4
  %fieldptr609 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 6
  store ptr null, ptr %fieldptr609, align 8
  %fieldptr610 = getelementptr %vk_pipeline_vertex_input_state_create_info, ptr %vertexInput, i32 0, i32 0
  store i32 19, ptr %fieldptr610, align 4
  %fieldptr611 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 0
  store i32 0, ptr %fieldptr611, align 4
  %fieldptr612 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 1
  store ptr null, ptr %fieldptr612, align 8
  %fieldptr613 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 2
  store i32 0, ptr %fieldptr613, align 4
  %fieldptr614 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 3
  store i32 0, ptr %fieldptr614, align 4
  %fieldptr615 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 4
  store i32 0, ptr %fieldptr615, align 4
  %fieldptr616 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 0
  store i32 20, ptr %fieldptr616, align 4
  %fieldptr617 = getelementptr %vk_pipeline_input_assembly_state_create_info, ptr %inputAssembly, i32 0, i32 3
  store i32 3, ptr %fieldptr617, align 4
  %fieldptr618 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 0
  store float 0.000000e+00, ptr %fieldptr618, align 4
  %fieldptr619 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 1
  store float 0.000000e+00, ptr %fieldptr619, align 4
  %fieldptr620 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 2
  store float 0.000000e+00, ptr %fieldptr620, align 4
  %fieldptr621 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 3
  store float 0.000000e+00, ptr %fieldptr621, align 4
  %fieldptr622 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 4
  store float 0.000000e+00, ptr %fieldptr622, align 4
  %fieldptr623 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 5
  store float 0.000000e+00, ptr %fieldptr623, align 4
  %fieldptr624 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 0
  store float 0.000000e+00, ptr %fieldptr624, align 4
  %fieldptr625 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 1
  store float 0.000000e+00, ptr %fieldptr625, align 4
  %fieldptr626 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 2
  %extentWidth627 = load i32, ptr %extentWidth, align 4
  %casttmp = sitofp i32 %extentWidth627 to float
  store float %casttmp, ptr %fieldptr626, align 4
  %fieldptr628 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 3
  %extentHeight629 = load i32, ptr %extentHeight, align 4
  %casttmp630 = sitofp i32 %extentHeight629 to float
  store float %casttmp630, ptr %fieldptr628, align 4
  %fieldptr631 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 4
  store float 0.000000e+00, ptr %fieldptr631, align 4
  %fieldptr632 = getelementptr %vk_viewport, ptr %viewport, i32 0, i32 5
  store float 1.000000e+00, ptr %fieldptr632, align 4
  %fieldptr633 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 0
  store %vk_offset_2d zeroinitializer, ptr %fieldptr633, align 4
  %fieldptr634 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 1
  store %vk_extent_2d zeroinitializer, ptr %fieldptr634, align 4
  %fieldptr635 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 0
  %fieldptr636 = getelementptr %vk_offset_2d, ptr %fieldptr635, i32 0, i32 0
  store i32 0, ptr %fieldptr636, align 4
  %fieldptr637 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 0
  %fieldptr638 = getelementptr %vk_offset_2d, ptr %fieldptr637, i32 0, i32 1
  store i32 0, ptr %fieldptr638, align 4
  %fieldptr639 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 1
  %fieldptr640 = getelementptr %vk_extent_2d, ptr %fieldptr639, i32 0, i32 0
  %extentWidth641 = load i32, ptr %extentWidth, align 4
  store i32 %extentWidth641, ptr %fieldptr640, align 4
  %fieldptr642 = getelementptr %vk_rect_2d, ptr %scissor, i32 0, i32 1
  %fieldptr643 = getelementptr %vk_extent_2d, ptr %fieldptr642, i32 0, i32 1
  %extentHeight644 = load i32, ptr %extentHeight, align 4
  store i32 %extentHeight644, ptr %fieldptr643, align 4
  %fieldptr645 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 0
  store i32 0, ptr %fieldptr645, align 4
  %fieldptr646 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 1
  store ptr null, ptr %fieldptr646, align 8
  %fieldptr647 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 2
  store i32 0, ptr %fieldptr647, align 4
  %fieldptr648 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 3
  store i32 0, ptr %fieldptr648, align 4
  %fieldptr649 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 4
  store ptr null, ptr %fieldptr649, align 8
  %fieldptr650 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 5
  store i32 0, ptr %fieldptr650, align 4
  %fieldptr651 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 6
  store ptr null, ptr %fieldptr651, align 8
  %fieldptr652 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 0
  store i32 22, ptr %fieldptr652, align 4
  %fieldptr653 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 3
  store i32 1, ptr %fieldptr653, align 4
  %fieldptr654 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 4
  store ptr %viewport, ptr %fieldptr654, align 8
  %fieldptr655 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 5
  store i32 1, ptr %fieldptr655, align 4
  %fieldptr656 = getelementptr %vk_pipeline_viewport_state_create_info, ptr %viewportState, i32 0, i32 6
  store ptr %scissor, ptr %fieldptr656, align 8
  %fieldptr657 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 0
  store i32 0, ptr %fieldptr657, align 4
  %fieldptr658 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 1
  store ptr null, ptr %fieldptr658, align 8
  %fieldptr659 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 2
  store i32 0, ptr %fieldptr659, align 4
  %fieldptr660 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 3
  store i32 0, ptr %fieldptr660, align 4
  %fieldptr661 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 4
  store i32 0, ptr %fieldptr661, align 4
  %fieldptr662 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 5
  store i32 0, ptr %fieldptr662, align 4
  %fieldptr663 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 6
  store i32 0, ptr %fieldptr663, align 4
  %fieldptr664 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 7
  store i32 0, ptr %fieldptr664, align 4
  %fieldptr665 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 8
  store i32 0, ptr %fieldptr665, align 4
  %fieldptr666 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 9
  store float 0.000000e+00, ptr %fieldptr666, align 4
  %fieldptr667 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 10
  store float 0.000000e+00, ptr %fieldptr667, align 4
  %fieldptr668 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 11
  store float 0.000000e+00, ptr %fieldptr668, align 4
  %fieldptr669 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 12
  store float 0.000000e+00, ptr %fieldptr669, align 4
  %fieldptr670 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 0
  store i32 23, ptr %fieldptr670, align 4
  %fieldptr671 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 5
  store i32 0, ptr %fieldptr671, align 4
  %fieldptr672 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 12
  store float 1.000000e+00, ptr %fieldptr672, align 4
  %fieldptr673 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 6
  store i32 0, ptr %fieldptr673, align 4
  %fieldptr674 = getelementptr %vk_pipeline_rasterization_state_create_info, ptr %rasterizer, i32 0, i32 7
  store i32 1, ptr %fieldptr674, align 4
  %fieldptr675 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 0
  store i32 0, ptr %fieldptr675, align 4
  %fieldptr676 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 1
  store ptr null, ptr %fieldptr676, align 8
  %fieldptr677 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 2
  store i32 0, ptr %fieldptr677, align 4
  %fieldptr678 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 3
  store i32 0, ptr %fieldptr678, align 4
  %fieldptr679 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 4
  store i32 0, ptr %fieldptr679, align 4
  %fieldptr680 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 5
  store float 0.000000e+00, ptr %fieldptr680, align 4
  %fieldptr681 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 6
  store ptr null, ptr %fieldptr681, align 8
  %fieldptr682 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 7
  store i32 0, ptr %fieldptr682, align 4
  %fieldptr683 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 8
  store i32 0, ptr %fieldptr683, align 4
  %fieldptr684 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 0
  store i32 24, ptr %fieldptr684, align 4
  %fieldptr685 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 3
  store i32 1, ptr %fieldptr685, align 4
  %fieldptr686 = getelementptr %vk_pipeline_multisample_state_create_info, ptr %multisampling, i32 0, i32 5
  store float 1.000000e+00, ptr %fieldptr686, align 4
  %fieldptr687 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 0
  store i32 0, ptr %fieldptr687, align 4
  %fieldptr688 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 1
  store i32 0, ptr %fieldptr688, align 4
  %fieldptr689 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 2
  store i32 0, ptr %fieldptr689, align 4
  %fieldptr690 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 3
  store i32 0, ptr %fieldptr690, align 4
  %fieldptr691 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 4
  store i32 0, ptr %fieldptr691, align 4
  %fieldptr692 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 5
  store i32 0, ptr %fieldptr692, align 4
  %fieldptr693 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 6
  store i32 0, ptr %fieldptr693, align 4
  %fieldptr694 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 7
  store i32 0, ptr %fieldptr694, align 4
  %fieldptr695 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 7
  store i32 15, ptr %fieldptr695, align 4
  %fieldptr696 = getelementptr %vk_pipeline_color_blend_attachment_state, ptr %colorBlendAttachment, i32 0, i32 0
  store i32 0, ptr %fieldptr696, align 4
  %fieldptr697 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 0
  store i32 0, ptr %fieldptr697, align 4
  %fieldptr698 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 1
  store ptr null, ptr %fieldptr698, align 8
  %fieldptr699 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 2
  store i32 0, ptr %fieldptr699, align 4
  %fieldptr700 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 3
  store i32 0, ptr %fieldptr700, align 4
  %fieldptr701 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 4
  store i32 0, ptr %fieldptr701, align 4
  %fieldptr702 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 5
  store i32 0, ptr %fieldptr702, align 4
  %fieldptr703 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 6
  store ptr null, ptr %fieldptr703, align 8
  %fieldptr704 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 7
  store float 0.000000e+00, ptr %fieldptr704, align 4
  %fieldptr705 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 8
  store float 0.000000e+00, ptr %fieldptr705, align 4
  %fieldptr706 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 9
  store float 0.000000e+00, ptr %fieldptr706, align 4
  %fieldptr707 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 10
  store float 0.000000e+00, ptr %fieldptr707, align 4
  %fieldptr708 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 0
  store i32 26, ptr %fieldptr708, align 4
  %fieldptr709 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 5
  store i32 1, ptr %fieldptr709, align 4
  %fieldptr710 = getelementptr %vk_pipeline_color_blend_state_create_info, ptr %colorBlending, i32 0, i32 6
  store ptr %colorBlendAttachment, ptr %fieldptr710, align 8
  %fieldptr711 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr711, align 4
  %fieldptr712 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr712, align 8
  %fieldptr713 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr713, align 4
  %fieldptr714 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr714, align 4
  %fieldptr715 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr715, align 8
  %fieldptr716 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr716, align 4
  %fieldptr717 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr717, align 8
  %fieldptr718 = getelementptr %vk_pipeline_layout_create_info, ptr %layoutInfo, i32 0, i32 0
  store i32 30, ptr %fieldptr718, align 4
  store i32 0, ptr %pipelineLayout, align 4
  %device719 = load ptr, ptr %device, align 8
  %calltmp720 = call i32 @vkCreatePipelineLayout(ptr %device719, ptr %layoutInfo, ptr null, ptr %pipelineLayout)
  store i32 %calltmp720, ptr %result, align 4
  %result721 = load i32, ptr %result, align 4
  %netmp722 = icmp ne i32 %result721, 0
  br i1 %netmp722, label %then723, label %else724

then723:                                          ; preds = %merge574
  call void @tec_print_string(ptr @str.28)
  call void @tec_exit(i32 1)
  br label %merge725

else724:                                          ; preds = %merge574
  br label %merge725

merge725:                                         ; preds = %else724, %then723
  %fieldptr726 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr726, align 4
  %fieldptr727 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr727, align 8
  %fieldptr728 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr728, align 4
  %fieldptr729 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr729, align 4
  %fieldptr730 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr730, align 8
  %fieldptr731 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 5
  store ptr null, ptr %fieldptr731, align 8
  %fieldptr732 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr732, align 8
  %fieldptr733 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 7
  store ptr null, ptr %fieldptr733, align 8
  %fieldptr734 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 8
  store ptr null, ptr %fieldptr734, align 8
  %fieldptr735 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 9
  store ptr null, ptr %fieldptr735, align 8
  %fieldptr736 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 10
  store ptr null, ptr %fieldptr736, align 8
  %fieldptr737 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 11
  store ptr null, ptr %fieldptr737, align 8
  %fieldptr738 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 12
  store ptr null, ptr %fieldptr738, align 8
  %fieldptr739 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 13
  store ptr null, ptr %fieldptr739, align 8
  %fieldptr740 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 14
  store ptr null, ptr %fieldptr740, align 8
  %fieldptr741 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 15
  store ptr null, ptr %fieldptr741, align 8
  %fieldptr742 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 16
  store i32 0, ptr %fieldptr742, align 4
  %fieldptr743 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 17
  store ptr null, ptr %fieldptr743, align 8
  %fieldptr744 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 18
  store i32 0, ptr %fieldptr744, align 4
  %fieldptr745 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 0
  store i32 28, ptr %fieldptr745, align 4
  %fieldptr746 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 3
  store i32 2, ptr %fieldptr746, align 4
  %fieldptr747 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 4
  %arrayptr748 = getelementptr [2 x %vk_pipeline_shader_stage_create_info], ptr %stages, i32 0, i32 0
  store ptr %arrayptr748, ptr %fieldptr747, align 8
  %fieldptr749 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 5
  store ptr %vertexInput, ptr %fieldptr749, align 8
  %fieldptr750 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 6
  store ptr %inputAssembly, ptr %fieldptr750, align 8
  %fieldptr751 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 8
  store ptr %viewportState, ptr %fieldptr751, align 8
  %fieldptr752 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 9
  store ptr %rasterizer, ptr %fieldptr752, align 8
  %fieldptr753 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 10
  store ptr %multisampling, ptr %fieldptr753, align 8
  %fieldptr754 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 12
  store ptr %colorBlending, ptr %fieldptr754, align 8
  %fieldptr755 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 14
  %pipelineLayout756 = load ptr, ptr %pipelineLayout, align 8
  store ptr %pipelineLayout756, ptr %fieldptr755, align 8
  %fieldptr757 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 15
  %renderPass758 = load ptr, ptr %renderPass, align 8
  store ptr %renderPass758, ptr %fieldptr757, align 8
  %fieldptr759 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 16
  store i32 0, ptr %fieldptr759, align 4
  %fieldptr760 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 17
  store i32 0, ptr %fieldptr760, align 4
  %fieldptr761 = getelementptr %vk_graphics_pipeline_create_info, ptr %pipelineInfo, i32 0, i32 18
  store i32 -1, ptr %fieldptr761, align 4
  store i32 0, ptr %pipeline, align 4
  %device762 = load ptr, ptr %device, align 8
  %calltmp763 = call i32 @vkCreateGraphicsPipelines(ptr %device762, ptr null, i32 1, ptr %pipelineInfo, ptr null, ptr %pipeline)
  store i32 %calltmp763, ptr %result, align 4
  %device764 = load ptr, ptr %device, align 8
  %vertModule765 = load ptr, ptr %vertModule, align 8
  call void @vkDestroyShaderModule(ptr %device764, ptr %vertModule765, ptr null)
  %device766 = load ptr, ptr %device, align 8
  %fragModule767 = load ptr, ptr %fragModule, align 8
  call void @vkDestroyShaderModule(ptr %device766, ptr %fragModule767, ptr null)
  %result768 = load i32, ptr %result, align 4
  %netmp769 = icmp ne i32 %result768, 0
  br i1 %netmp769, label %then770, label %else771

then770:                                          ; preds = %merge725
  call void @tec_print_string(ptr @str.29)
  call void @tec_exit(i32 1)
  br label %merge772

else771:                                          ; preds = %merge725
  br label %merge772

merge772:                                         ; preds = %else771, %then770
  call void @tec_print_string(ptr @str.30)
  %imageCount773 = load i32, ptr %imageCount, align 4
  %multmp774 = mul i32 %imageCount773, 8
  %widen775 = sext i32 %multmp774 to i64
  %calltmp776 = call ptr @malloc(i64 %widen775)
  store ptr %calltmp776, ptr %framebuffers, align 8
  store i32 0, ptr %fb, align 4
  br label %whilecond777

whilecond777:                                     ; preds = %whilebody778, %merge772
  %fb780 = load i32, ptr %fb, align 4
  %imageCount781 = load i32, ptr %imageCount, align 4
  %lttmp782 = icmp slt i32 %fb780, %imageCount781
  br i1 %lttmp782, label %whilebody778, label %whileafter779

whilebody778:                                     ; preds = %whilecond777
  %fb783 = load i32, ptr %fb, align 4
  %arrptr784 = load ptr, ptr %imageViews, align 8
  %elemptr785 = getelementptr ptr, ptr %arrptr784, i32 %fb783
  %elemval786 = load ptr, ptr %elemptr785, align 8
  %elemptr787 = getelementptr [1 x ptr], ptr %attachments, i32 0, i32 0
  store ptr %elemval786, ptr %elemptr787, align 8
  %fieldptr788 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr788, align 4
  %fieldptr789 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr789, align 8
  %fieldptr790 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr790, align 4
  %fieldptr791 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr791, align 8
  %fieldptr792 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr792, align 4
  %fieldptr793 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 5
  store ptr null, ptr %fieldptr793, align 8
  %fieldptr794 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 6
  store i32 0, ptr %fieldptr794, align 4
  %fieldptr795 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 7
  store i32 0, ptr %fieldptr795, align 4
  %fieldptr796 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 8
  store i32 0, ptr %fieldptr796, align 4
  %fieldptr797 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 0
  store i32 37, ptr %fieldptr797, align 4
  %fieldptr798 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 3
  %renderPass799 = load ptr, ptr %renderPass, align 8
  store ptr %renderPass799, ptr %fieldptr798, align 8
  %fieldptr800 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 4
  store i32 1, ptr %fieldptr800, align 4
  %fieldptr801 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 5
  %arrayptr802 = getelementptr [1 x ptr], ptr %attachments, i32 0, i32 0
  store ptr %arrayptr802, ptr %fieldptr801, align 8
  %fieldptr803 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 6
  %extentWidth804 = load i32, ptr %extentWidth, align 4
  store i32 %extentWidth804, ptr %fieldptr803, align 4
  %fieldptr805 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 7
  %extentHeight806 = load i32, ptr %extentHeight, align 4
  store i32 %extentHeight806, ptr %fieldptr805, align 4
  %fieldptr807 = getelementptr %vk_framebuffer_create_info, ptr %framebufferInfo, i32 0, i32 8
  store i32 1, ptr %fieldptr807, align 4
  store i32 0, ptr %framebuffer, align 4
  %device808 = load ptr, ptr %device, align 8
  %calltmp809 = call i32 @vkCreateFramebuffer(ptr %device808, ptr %framebufferInfo, ptr null, ptr %framebuffer)
  %fb810 = load i32, ptr %fb, align 4
  %framebuffer811 = load ptr, ptr %framebuffer, align 8
  %arrptr812 = load ptr, ptr %framebuffers, align 8
  %elemptr813 = getelementptr ptr, ptr %arrptr812, i32 %fb810
  store ptr %framebuffer811, ptr %elemptr813, align 8
  %fb814 = load i32, ptr %fb, align 4
  %addtmp815 = add i32 %fb814, 1
  store i32 %addtmp815, ptr %fb, align 4
  br label %whilecond777

whileafter779:                                    ; preds = %whilecond777
  call void @tec_print_string(ptr @str.31)
  %fieldptr816 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr816, align 4
  %fieldptr817 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr817, align 8
  %fieldptr818 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr818, align 4
  %fieldptr819 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr819, align 4
  %fieldptr820 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 0
  store i32 39, ptr %fieldptr820, align 4
  %fieldptr821 = getelementptr %vk_command_pool_create_info, ptr %poolInfo, i32 0, i32 3
  %graphicsFamily822 = load i32, ptr %graphicsFamily, align 4
  store i32 %graphicsFamily822, ptr %fieldptr821, align 4
  store i32 0, ptr %commandPool, align 4
  %device823 = load ptr, ptr %device, align 8
  %calltmp824 = call i32 @vkCreateCommandPool(ptr %device823, ptr %poolInfo, ptr null, ptr %commandPool)
  %imageCount825 = load i32, ptr %imageCount, align 4
  %multmp826 = mul i32 %imageCount825, 8
  %widen827 = sext i32 %multmp826 to i64
  %calltmp828 = call ptr @malloc(i64 %widen827)
  store ptr %calltmp828, ptr %commandBuffers, align 8
  %fieldptr829 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr829, align 4
  %fieldptr830 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr830, align 8
  %fieldptr831 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 2
  store ptr null, ptr %fieldptr831, align 8
  %fieldptr832 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr832, align 4
  %fieldptr833 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr833, align 4
  %fieldptr834 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 0
  store i32 40, ptr %fieldptr834, align 4
  %fieldptr835 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 2
  %commandPool836 = load ptr, ptr %commandPool, align 8
  store ptr %commandPool836, ptr %fieldptr835, align 8
  %fieldptr837 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 3
  store i32 0, ptr %fieldptr837, align 4
  %fieldptr838 = getelementptr %vk_command_buffer_allocate_info, ptr %allocInfo, i32 0, i32 4
  %imageCount839 = load i32, ptr %imageCount, align 4
  store i32 %imageCount839, ptr %fieldptr838, align 4
  %device840 = load ptr, ptr %device, align 8
  %commandBuffers841 = load ptr, ptr %commandBuffers, align 8
  %calltmp842 = call i32 @vkAllocateCommandBuffers(ptr %device840, ptr %allocInfo, ptr %commandBuffers841)
  %fieldptr843 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 0
  store float 0.000000e+00, ptr %fieldptr843, align 4
  %fieldptr844 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 1
  store float 0.000000e+00, ptr %fieldptr844, align 4
  %fieldptr845 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 2
  store float 0.000000e+00, ptr %fieldptr845, align 4
  %fieldptr846 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 3
  store float 0.000000e+00, ptr %fieldptr846, align 4
  %fieldptr847 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 0
  store float 0x3F847AE140000000, ptr %fieldptr847, align 4
  %fieldptr848 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 1
  store float 0x3F847AE140000000, ptr %fieldptr848, align 4
  %fieldptr849 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 2
  store float 0x3F9EB851E0000000, ptr %fieldptr849, align 4
  %fieldptr850 = getelementptr %vk_clear_value, ptr %clearColor, i32 0, i32 3
  store float 1.000000e+00, ptr %fieldptr850, align 4
  store i32 0, ptr %cb, align 4
  br label %whilecond851

whilecond851:                                     ; preds = %whilebody852, %whileafter779
  %cb854 = load i32, ptr %cb, align 4
  %imageCount855 = load i32, ptr %imageCount, align 4
  %lttmp856 = icmp slt i32 %cb854, %imageCount855
  br i1 %lttmp856, label %whilebody852, label %whileafter853

whilebody852:                                     ; preds = %whilecond851
  %cb857 = load i32, ptr %cb, align 4
  %arrptr858 = load ptr, ptr %commandBuffers, align 8
  %elemptr859 = getelementptr ptr, ptr %arrptr858, i32 %cb857
  %elemval860 = load ptr, ptr %elemptr859, align 8
  store ptr %elemval860, ptr %commandBuffer, align 8
  %fieldptr861 = getelementptr %vk_command_buffer_begin_info, ptr %beginInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr861, align 4
  %fieldptr862 = getelementptr %vk_command_buffer_begin_info, ptr %beginInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr862, align 8
  %fieldptr863 = getelementptr %vk_command_buffer_begin_info, ptr %beginInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr863, align 4
  %fieldptr864 = getelementptr %vk_command_buffer_begin_info, ptr %beginInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr864, align 8
  %fieldptr865 = getelementptr %vk_command_buffer_begin_info, ptr %beginInfo, i32 0, i32 0
  store i32 42, ptr %fieldptr865, align 4
  %commandBuffer866 = load ptr, ptr %commandBuffer, align 8
  %calltmp867 = call i32 @vkBeginCommandBuffer(ptr %commandBuffer866, ptr %beginInfo)
  %fieldptr868 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 0
  store i32 0, ptr %fieldptr868, align 4
  %fieldptr869 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 1
  store ptr null, ptr %fieldptr869, align 8
  %fieldptr870 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 2
  store ptr null, ptr %fieldptr870, align 8
  %fieldptr871 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 3
  store ptr null, ptr %fieldptr871, align 8
  %fieldptr872 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 4
  store %vk_rect_2d zeroinitializer, ptr %fieldptr872, align 4
  %fieldptr873 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 5
  store i32 0, ptr %fieldptr873, align 4
  %fieldptr874 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 6
  store ptr null, ptr %fieldptr874, align 8
  %fieldptr875 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 0
  store i32 43, ptr %fieldptr875, align 4
  %fieldptr876 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 2
  %renderPass877 = load ptr, ptr %renderPass, align 8
  store ptr %renderPass877, ptr %fieldptr876, align 8
  %fieldptr878 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 3
  %cb879 = load i32, ptr %cb, align 4
  %arrptr880 = load ptr, ptr %framebuffers, align 8
  %elemptr881 = getelementptr ptr, ptr %arrptr880, i32 %cb879
  %elemval882 = load ptr, ptr %elemptr881, align 8
  store ptr %elemval882, ptr %fieldptr878, align 8
  %fieldptr883 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 4
  %fieldptr884 = getelementptr %vk_rect_2d, ptr %fieldptr883, i32 0, i32 0
  %fieldptr885 = getelementptr %vk_offset_2d, ptr %fieldptr884, i32 0, i32 0
  store i32 0, ptr %fieldptr885, align 4
  %fieldptr886 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 4
  %fieldptr887 = getelementptr %vk_rect_2d, ptr %fieldptr886, i32 0, i32 0
  %fieldptr888 = getelementptr %vk_offset_2d, ptr %fieldptr887, i32 0, i32 1
  store i32 0, ptr %fieldptr888, align 4
  %fieldptr889 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 4
  %fieldptr890 = getelementptr %vk_rect_2d, ptr %fieldptr889, i32 0, i32 1
  %fieldptr891 = getelementptr %vk_extent_2d, ptr %fieldptr890, i32 0, i32 0
  %extentWidth892 = load i32, ptr %extentWidth, align 4
  store i32 %extentWidth892, ptr %fieldptr891, align 4
  %fieldptr893 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 4
  %fieldptr894 = getelementptr %vk_rect_2d, ptr %fieldptr893, i32 0, i32 1
  %fieldptr895 = getelementptr %vk_extent_2d, ptr %fieldptr894, i32 0, i32 1
  %extentHeight896 = load i32, ptr %extentHeight, align 4
  store i32 %extentHeight896, ptr %fieldptr895, align 4
  %fieldptr897 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 5
  store i32 1, ptr %fieldptr897, align 4
  %fieldptr898 = getelementptr %vk_render_pass_begin_info, ptr %renderPassBegin, i32 0, i32 6
  store ptr %clearColor, ptr %fieldptr898, align 8
  %commandBuffer899 = load ptr, ptr %commandBuffer, align 8
  call void @vkCmdBeginRenderPass(ptr %commandBuffer899, ptr %renderPassBegin, i32 0)
  %commandBuffer900 = load ptr, ptr %commandBuffer, align 8
  %pipeline901 = load ptr, ptr %pipeline, align 8
  call void @vkCmdBindPipeline(ptr %commandBuffer900, i32 0, ptr %pipeline901)
  %commandBuffer902 = load ptr, ptr %commandBuffer, align 8
  call void @vkCmdDraw(ptr %commandBuffer902, i32 3, i32 1, i32 0, i32 0)
  %commandBuffer903 = load ptr, ptr %commandBuffer, align 8
  call void @vkCmdEndRenderPass(ptr %commandBuffer903)
  %commandBuffer904 = load ptr, ptr %commandBuffer, align 8
  %calltmp905 = call i32 @vkEndCommandBuffer(ptr %commandBuffer904)
  %cb906 = load i32, ptr %cb, align 4
  %addtmp907 = add i32 %cb906, 1
  store i32 %addtmp907, ptr %cb, align 4
  br label %whilecond851

whileafter853:                                    ; preds = %whilecond851
  call void @tec_print_string(ptr @str.32)
  %fieldptr908 = getelementptr %vk_semaphore_create_info, ptr %semInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr908, align 4
  %fieldptr909 = getelementptr %vk_semaphore_create_info, ptr %semInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr909, align 8
  %fieldptr910 = getelementptr %vk_semaphore_create_info, ptr %semInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr910, align 4
  %fieldptr911 = getelementptr %vk_semaphore_create_info, ptr %semInfo, i32 0, i32 0
  store i32 9, ptr %fieldptr911, align 4
  %fieldptr912 = getelementptr %vk_fence_create_info, ptr %fenceInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr912, align 4
  %fieldptr913 = getelementptr %vk_fence_create_info, ptr %fenceInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr913, align 8
  %fieldptr914 = getelementptr %vk_fence_create_info, ptr %fenceInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr914, align 4
  %fieldptr915 = getelementptr %vk_fence_create_info, ptr %fenceInfo, i32 0, i32 0
  store i32 8, ptr %fieldptr915, align 4
  %fieldptr916 = getelementptr %vk_fence_create_info, ptr %fenceInfo, i32 0, i32 2
  store i32 1, ptr %fieldptr916, align 4
  %elemptr917 = getelementptr [2 x ptr], ptr %imageAvailable, i32 0, i32 0
  store i32 0, ptr %elemptr917, align 4
  %elemptr918 = getelementptr [2 x ptr], ptr %imageAvailable, i32 0, i32 1
  store i32 0, ptr %elemptr918, align 4
  %elemptr919 = getelementptr [2 x ptr], ptr %renderFinished, i32 0, i32 0
  store i32 0, ptr %elemptr919, align 4
  %elemptr920 = getelementptr [2 x ptr], ptr %renderFinished, i32 0, i32 1
  store i32 0, ptr %elemptr920, align 4
  %elemptr921 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 0
  store i32 0, ptr %elemptr921, align 4
  %elemptr922 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 1
  store i32 0, ptr %elemptr922, align 4
  store i32 0, ptr %sf, align 4
  br label %whilecond923

whilecond923:                                     ; preds = %whilebody924, %whileafter853
  %sf926 = load i32, ptr %sf, align 4
  %lttmp927 = icmp slt i32 %sf926, 2
  br i1 %lttmp927, label %whilebody924, label %whileafter925

whilebody924:                                     ; preds = %whilecond923
  %device928 = load ptr, ptr %device, align 8
  %sf929 = load i32, ptr %sf, align 4
  %elemptr930 = getelementptr [2 x ptr], ptr %imageAvailable, i32 0, i32 %sf929
  %calltmp931 = call i32 @vkCreateSemaphore(ptr %device928, ptr %semInfo, ptr null, ptr %elemptr930)
  %device932 = load ptr, ptr %device, align 8
  %sf933 = load i32, ptr %sf, align 4
  %elemptr934 = getelementptr [2 x ptr], ptr %renderFinished, i32 0, i32 %sf933
  %calltmp935 = call i32 @vkCreateSemaphore(ptr %device932, ptr %semInfo, ptr null, ptr %elemptr934)
  %device936 = load ptr, ptr %device, align 8
  %sf937 = load i32, ptr %sf, align 4
  %elemptr938 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 %sf937
  %calltmp939 = call i32 @vkCreateFence(ptr %device936, ptr %fenceInfo, ptr null, ptr %elemptr938)
  %sf940 = load i32, ptr %sf, align 4
  %addtmp941 = add i32 %sf940, 1
  store i32 %addtmp941, ptr %sf, align 4
  br label %whilecond923

whileafter925:                                    ; preds = %whilecond923
  call void @tec_print_string(ptr @str.33)
  call void @tec_print_string(ptr @str.34)
  store i32 0, ptr %currentFrame, align 4
  br label %whilecond942

whilecond942:                                     ; preds = %merge1024, %whileafter925
  %window945 = load ptr, ptr %window, align 8
  %calltmp946 = call i32 @glfwWindowShouldClose(ptr %window945)
  %eqtmp947 = icmp eq i32 %calltmp946, 0
  br i1 %eqtmp947, label %whilebody943, label %whileafter944

whilebody943:                                     ; preds = %whilecond942
  call void @glfwPollEvents()
  %device948 = load ptr, ptr %device, align 8
  %currentFrame949 = load i32, ptr %currentFrame, align 4
  %elemptr950 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 %currentFrame949
  %calltmp951 = call i32 @vkWaitForFences(ptr %device948, i32 1, ptr %elemptr950, i32 1, i64 1000000000)
  store i32 0, ptr %imageIndex, align 4
  %device952 = load ptr, ptr %device, align 8
  %swapchain953 = load ptr, ptr %swapchain, align 8
  %currentFrame954 = load i32, ptr %currentFrame, align 4
  %elemptr955 = getelementptr [2 x ptr], ptr %imageAvailable, i32 0, i32 %currentFrame954
  %elemval956 = load ptr, ptr %elemptr955, align 8
  %calltmp957 = call i32 @vkAcquireNextImageKHR(ptr %device952, ptr %swapchain953, i64 1000000000, ptr %elemval956, ptr null, ptr %imageIndex)
  store i32 %calltmp957, ptr %acquireResult, align 4
  %acquireResult958 = load i32, ptr %acquireResult, align 4
  %eqtmp959 = icmp eq i32 %acquireResult958, 0
  %acquireResult960 = load i32, ptr %acquireResult, align 4
  %eqtmp961 = icmp eq i32 %acquireResult960, 1000001003
  %ortmp962 = or i1 %eqtmp959, %eqtmp961
  br i1 %ortmp962, label %then963, label %else964

whileafter944:                                    ; preds = %whilecond942
  %device1028 = load ptr, ptr %device, align 8
  %calltmp1029 = call i32 @vkDeviceWaitIdle(ptr %device1028)
  %window1030 = load ptr, ptr %window, align 8
  call void @glfwDestroyWindow(ptr %window1030)
  call void @glfwTerminate()
  call void @tec_print_string(ptr @str.36)
  ret void

then963:                                          ; preds = %whilebody943
  %device966 = load ptr, ptr %device, align 8
  %currentFrame967 = load i32, ptr %currentFrame, align 4
  %elemptr968 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 %currentFrame967
  %calltmp969 = call i32 @vkResetFences(ptr %device966, i32 1, ptr %elemptr968)
  store i32 1024, ptr %waitStage, align 4
  %fieldptr970 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr970, align 4
  %fieldptr971 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr971, align 8
  %fieldptr972 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr972, align 4
  %fieldptr973 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr973, align 8
  %fieldptr974 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 4
  store ptr null, ptr %fieldptr974, align 8
  %fieldptr975 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 5
  store i32 0, ptr %fieldptr975, align 4
  %fieldptr976 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr976, align 8
  %fieldptr977 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 7
  store i32 0, ptr %fieldptr977, align 4
  %fieldptr978 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 8
  store ptr null, ptr %fieldptr978, align 8
  %fieldptr979 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 0
  store i32 4, ptr %fieldptr979, align 4
  %fieldptr980 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 2
  store i32 1, ptr %fieldptr980, align 4
  %fieldptr981 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 3
  %currentFrame982 = load i32, ptr %currentFrame, align 4
  %elemptr983 = getelementptr [2 x ptr], ptr %imageAvailable, i32 0, i32 %currentFrame982
  store ptr %elemptr983, ptr %fieldptr981, align 8
  %fieldptr984 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 4
  store ptr %waitStage, ptr %fieldptr984, align 8
  %fieldptr985 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 5
  store i32 1, ptr %fieldptr985, align 4
  %fieldptr986 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 6
  %imageIndex987 = load i32, ptr %imageIndex, align 4
  %arrptr988 = load ptr, ptr %commandBuffers, align 8
  %elemptr989 = getelementptr ptr, ptr %arrptr988, i32 %imageIndex987
  store ptr %elemptr989, ptr %fieldptr986, align 8
  %fieldptr990 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 7
  store i32 1, ptr %fieldptr990, align 4
  %fieldptr991 = getelementptr %vk_submit_info, ptr %submitInfo, i32 0, i32 8
  %currentFrame992 = load i32, ptr %currentFrame, align 4
  %elemptr993 = getelementptr [2 x ptr], ptr %renderFinished, i32 0, i32 %currentFrame992
  store ptr %elemptr993, ptr %fieldptr991, align 8
  %graphicsQueue994 = load ptr, ptr %graphicsQueue, align 8
  %currentFrame995 = load i32, ptr %currentFrame, align 4
  %elemptr996 = getelementptr [2 x ptr], ptr %inFlightFence, i32 0, i32 %currentFrame995
  %elemval997 = load ptr, ptr %elemptr996, align 8
  %calltmp998 = call i32 @vkQueueSubmit(ptr %graphicsQueue994, i32 1, ptr %submitInfo, ptr %elemval997)
  %fieldptr999 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 0
  store i32 0, ptr %fieldptr999, align 4
  %fieldptr1000 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 1
  store ptr null, ptr %fieldptr1000, align 8
  %fieldptr1001 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 2
  store i32 0, ptr %fieldptr1001, align 4
  %fieldptr1002 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 3
  store ptr null, ptr %fieldptr1002, align 8
  %fieldptr1003 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 4
  store i32 0, ptr %fieldptr1003, align 4
  %fieldptr1004 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 5
  store ptr null, ptr %fieldptr1004, align 8
  %fieldptr1005 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 6
  store ptr null, ptr %fieldptr1005, align 8
  %fieldptr1006 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 7
  store ptr null, ptr %fieldptr1006, align 8
  %fieldptr1007 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 0
  store i32 1000001001, ptr %fieldptr1007, align 4
  %fieldptr1008 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 2
  store i32 1, ptr %fieldptr1008, align 4
  %fieldptr1009 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 3
  %currentFrame1010 = load i32, ptr %currentFrame, align 4
  %elemptr1011 = getelementptr [2 x ptr], ptr %renderFinished, i32 0, i32 %currentFrame1010
  store ptr %elemptr1011, ptr %fieldptr1009, align 8
  %fieldptr1012 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 4
  store i32 1, ptr %fieldptr1012, align 4
  %fieldptr1013 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 5
  store ptr %swapchain, ptr %fieldptr1013, align 8
  %fieldptr1014 = getelementptr %vk_present_info, ptr %presentInfo, i32 0, i32 6
  store ptr %imageIndex, ptr %fieldptr1014, align 8
  %presentQueue1015 = load ptr, ptr %presentQueue, align 8
  %calltmp1016 = call i32 @vkQueuePresentKHR(ptr %presentQueue1015, ptr %presentInfo)
  %currentFrame1017 = load i32, ptr %currentFrame, align 4
  %addtmp1018 = add i32 %currentFrame1017, 1
  %remtmp = srem i32 %addtmp1018, 2
  store i32 %remtmp, ptr %currentFrame, align 4
  br label %merge965

else964:                                          ; preds = %whilebody943
  br label %merge965

merge965:                                         ; preds = %else964, %then963
  %window1019 = load ptr, ptr %window, align 8
  %calltmp1020 = call i32 @glfwGetKey(ptr %window1019, i32 256)
  %eqtmp1021 = icmp eq i32 %calltmp1020, 1
  br i1 %eqtmp1021, label %then1022, label %else1023

then1022:                                         ; preds = %merge965
  call void @tec_print_string(ptr @str.35)
  %device1025 = load ptr, ptr %device, align 8
  %calltmp1026 = call i32 @vkDeviceWaitIdle(ptr %device1025)
  %window1027 = load ptr, ptr %window, align 8
  call void @glfwDestroyWindow(ptr %window1027)
  call void @glfwTerminate()
  call void @tec_exit(i32 0)
  br label %merge1024

else1023:                                         ; preds = %merge965
  br label %merge1024

merge1024:                                        ; preds = %else1023, %then1022
  br label %whilecond942
}
