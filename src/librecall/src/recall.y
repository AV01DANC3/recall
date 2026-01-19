%require "3.0"
%language "c++"
%locations

%defines
%define api.parser.class {Parser}
%define api.namespace {recall}
%define api.prefix {recall_}
%define api.value.type variant
%define api.token.raw
%define parse.error verbose

%{
    #include "fmt/base.h"
    #include "fmt/format.h"
    
    #include "RecallParser.gen.hpp"

    int recall_lex(recall::Parser::value_type* value, recall::Parser::location_type* location);

    void recall::Parser::error(const recall::Parser::location_type& location, const std::string& message)
    {
        auto begin = location.begin;
        auto end = location.end;

        fmt::println(stderr, "error({}:{}): {}", begin.line, begin.column, message);
    }
%}

%start Program

%%

Program:
;

%%
