find_package(Qt6 REQUIRED COMPONENTS DBus)

add_library(${CMAKE_PROJECT_NAME} main.cpp)
set_target_properties(${CMAKE_PROJECT_NAME} PROPERTIES AUTOMOC ON)
# Size-optimised shell: the engine dominates CPU, the shell should
# dominate neither flash nor RAM. -Os over the distro -O2/-O3.
target_compile_options(${CMAKE_PROJECT_NAME} PRIVATE -Os -ffunction-sections -fdata-sections)
target_link_options(${CMAKE_PROJECT_NAME} PRIVATE -Wl,--gc-sections)

asteroid_app_qml_module(${CMAKE_PROJECT_NAME}
	main.qml
)

target_link_libraries(
	${CMAKE_PROJECT_NAME}
	PUBLIC
		Asteroid::AsteroidApp6
		Qt6::DBus
)

install(
	TARGETS ${CMAKE_PROJECT_NAME}
	DESTINATION ${CMAKE_INSTALL_LIBDIR}
)
