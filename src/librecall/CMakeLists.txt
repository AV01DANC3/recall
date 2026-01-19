# ./src/librecall/CMakeLists.txt
#
# Copyright (c) 2026 recall developers
# 
# Permission is hereby granted, free of charge, to any person obtaining a copy of this software
# and associated documentation files (the “Software”), to deal in the Software without
# restriction, including without limitation the rights to use, copy, modify, merge, publish,
# distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom
# the Software is furnished to do so, subject to the following conditions:
# 
# The above copyright notice and this permission notice shall be included in all copies or
# substantial portions of the Software.
# 
# THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING
# BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
# NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM,
# DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
# FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
#

FetchContent_Declare(fmt GIT_REPOSITORY https://github.com/fmtlib/fmt.git GIT_TAG 11.2.0)
FetchContent_MakeAvailable(fmt)

set(CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

find_package(re2c REQUIRED)
find_package(BISON 3.0 REQUIRED)

set(LEXER_CPP_OUT "${CMAKE_CURRENT_BINARY_DIR}/RecallLexer.gen.cpp")

set(PARSER_HPP_OUT "${CMAKE_CURRENT_BINARY_DIR}/RecallParser.gen.hpp")
set(PARSER_CPP_OUT "${CMAKE_CURRENT_BINARY_DIR}/RecallParser.gen.cpp")

add_custom_command(OUTPUT "${LEXER_CPP_OUT}"
    DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/src/recall.re
    COMMAND re2c::re2c ARGS -o ${LEXER_CPP_OUT} ${CMAKE_CURRENT_SOURCE_DIR}/src/recall.re
)

bison_target(PARSER "${CMAKE_CURRENT_SOURCE_DIR}/src/recall.y" "${PARSER_CPP_OUT}" DEFINES_FILE "${PARSER_HPP_OUT}")

add_library(recall STATIC
    include/hello.hpp
    src/hello.cpp

    ${LEXER_CPP_OUT}
    ${PARSER_HPP_OUT}
    ${PARSER_CPP_OUT}
)

target_include_directories(recall PRIVATE
    ${CMAKE_CURRENT_BINARY_DIR}
)

target_include_directories(recall PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_link_libraries(recall PUBLIC
    fmt
)
