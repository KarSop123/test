cmake_minimum_required(VERSION 3.10)
project(RaylibTemplate)

set(CMAKE_CXX_STANDARD 17)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Szukamy źródeł
file(GLOB_RECURSE SOURCES "src/*.cpp" "src/*.h")

# Nagłówki są wspólne
include_directories(include)

# --- LOGIKA WYBORU BIBLIOTEK ---
if(WIN32)
    # Windows: celujemy w folder lib/win
    link_directories(lib/win)
    set(PLATFORM_LIBRARIES raylib gdi32 winmm)
    message(STATUS "Konfiguracja dla Windows (używam lib/win)")
else()
    # Linux: celujemy w folder lib/linux
    link_directories(lib/linux)
    # Linux potrzebuje dodatkowych bibliotek systemowych do działania raylib
    set(PLATFORM_LIBRARIES raylib m pthread dl rt X11)
    message(STATUS "Konfiguracja dla Linux (używam lib/linux)")
endif()

# Tworzenie pliku wykonywalnego
add_executable(${PROJECT_NAME} ${SOURCES})

add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${CMAKE_SOURCE_DIR}/assets"
        "$<TARGET_FILE_DIR:${PROJECT_NAME}>/assets"
    COMMENT "--- Kopiowanie zasobow (assets) do folderu bin ---"
)
# Linkowanie
target_link_libraries(${PROJECT_NAME} ${PLATFORM_LIBRARIES})

# EXE ląduje w głównym folderze
set_target_properties(${PROJECT_NAME} PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin")
