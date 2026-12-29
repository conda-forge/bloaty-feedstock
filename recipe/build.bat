@echo on

cmake -S . -B build -GNinja %CMAKE_ARGS% ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreadedDLL ^
  -DBUILD_TESTING=OFF
if errorlevel 1 exit 1

cmake --build build --target install
if errorlevel 1 exit 1
