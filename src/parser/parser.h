#ifndef PARSER_H
#define PARSER_H
#include "../lexer/lexer.h"
#include <stdbool.h>

typedef enum JSON_type
{
    JSON_STRING,
    JSON_NUMBER,
    JSON_ARRAY,
    JSON_OBJECT,
    JSON_BOOLEAN,
    JSON_NULL,
} JSON_type;

typedef struct JSON_pair
{
    char *key;
    JSON_value *value;
} JSON_pair;

typedef struct JSON_value
{
    char *key;
    union
    {
        char *string;
        double number;
        bool boolean;

        struct
        {
            JSON_pair *pairs;
            size_t count;
        } object;

        struct
        {
            JSON_value **values;
            size_t count
        } array;

    } as;
} JSON_value;

typedef struct Parser
{
    Token_list *tokens;
    size_t current;
} Parser;

void parser(char *path, bool analitic);

#endif
