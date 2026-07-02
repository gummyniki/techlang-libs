# Techlang Libraries

Community bindings for popular C libraries.

## Usage
Copy the .tec files you need into your project and import them:
!import(glfw.tec) as glfw;

Then compile with the appropriate -l flag:
techlang main.tec -l glfw -o myapp
