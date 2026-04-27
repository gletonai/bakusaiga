cmake_minimum_required(VERSION 3.10)
project(uSockets C CXX)

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 17)

include(GNUInstallDirs)

option(BUILD_SHARED_LIBS "Build shared libraries" OFF)

find_package(OpenSSL REQUIRED)

set(USOCKETS_SRC
    src/bsd.c
    src/context.c
    src/loop.c
    src/socket.c
    src/udp.c
    src/quic.c
    src/crypto/openssl.c
    src/crypto/sni_tree.cpp
    src/eventing/epoll_kqueue.c
)

add_library(uSockets ${USOCKETS_SRC})
target_include_directories(uSockets PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${CMAKE_CURRENT_SOURCE_DIR}/src/internal
)
target_compile_definitions(uSockets PUBLIC LIBUS_USE_OPENSSL)
target_link_libraries(uSockets PUBLIC OpenSSL::SSL OpenSSL::Crypto)

set_target_properties(uSockets PROPERTIES
    VERSION 0.8.8
    SOVERSION 0
)

install(TARGETS uSockets
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

install(FILES src/libusockets.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
