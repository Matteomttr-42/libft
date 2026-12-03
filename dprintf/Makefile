# Name of the archive
NAME = libftdprintf.a

# Colors
RED    = \033[0;31m
GREEN  = \033[0;32m
YELLOW = \033[0;33m
BLUE   = \033[0;34m
RESET  = \033[0m

# Compiler and flags
CC = cc
CFLAGS = -Wall -Wextra -Werror

# Archive tool
AR = ar
ARFLAGS = rcs

# Directories
SRC_DIR = src
OBJ_DIR = obj

# Sources
SRCS = $(SRC_DIR)/ft_dprintf.c

# Objects
OBJS = $(SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

# Rules
all: $(NAME)

$(NAME): $(OBJS)
	@$(AR) $(ARFLAGS) $@ $^
	@echo "$(GREEN)✓ $(NAME) created$(RESET)"

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(OBJ_DIR)
	@$(CC) $(CFLAGS) -c $< -o $@
	@echo "$(BLUE)Compiling $<$(RESET)"

clean:
	@rm -rf $(OBJ_DIR)
	@echo "$(YELLOW)Object files deleted$(RESET)"

fclean: clean
	@rm -f $(NAME)
	@echo "$(RED)Archive deleted$(RESET)"

re: fclean all

.PHONY: all clean fclean re
