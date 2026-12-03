#include "../include/parser.h"

void parser(char *path, bool analitic) {
  Token_list *token = lexer(path);

  if (analitic)
    show_token_list(token);
  free_tokens(token);

}
