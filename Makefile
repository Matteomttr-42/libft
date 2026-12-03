# Name of the libft archive
NAME = libft.a

# Compiler + flags for executable
CC = cc
CFLAGS = -Wall -Wextra -Werror

# Compiler + flags for archive
AR = ar
ARFLAGS = rcs

# Name of the dprintf archive
PRINTF = dprintf/libftdprintf.a

# Source files
SRCS =	ft_isalpha.c \
		ft_isdigit.c \
		ft_isalnum.c \
		ft_isascii.c \
		ft_isprint.c \
		ft_strlen.c \
		ft_memset.c \
		ft_bzero.c \
		ft_memcpy.c \
		ft_memmove.c \
		ft_strlcpy.c \
		ft_strlcat.c \
		ft_toupper.c \
		ft_tolower.c \
		ft_strchr.c \
		ft_strrchr.c \
		ft_strncmp.c \
		ft_memchr.c \
		ft_memcmp.c \
		ft_strnstr.c \
		ft_atoi.c \
		ft_calloc.c \
		ft_strdup.c \
		ft_substr.c \
		ft_strjoin.c \
		ft_strtrim.c \
		ft_split.c \
		ft_itoa.c \
		ft_strmapi.c \
		ft_striteri.c \
		ft_putchar_fd.c \
		ft_putstr_fd.c \
		ft_putendl_fd.c \
		ft_putnbr_fd.c \
		ft_lstnew.c \
		ft_lstadd_front.c \
		ft_lstsize.c \
		ft_lstlast.c \
		ft_lstadd_back.c \
		ft_lstdelone.c \
		ft_lstclear.c \
		ft_lstiter.c \
		ft_lstmap.c \
		ft_strcat.c \
		ft_strcpy.c \
		ft_putbits_fd.c \
		ft_strncpy.c \
		ft_strcmp.c \
		ft_lstsplit.c \
		ft_lstfirst.c \
		ft_puthexa_fd.c \
		ft_putptr_fd.c \
		ft_putunbr_fd.c

# Object files
OBJS = $(SRCS:.c=.o)

# Colors
GREEN = \033[0;32m
YELLOW = \033[0;33m
RED = \033[0;31m
RESET = \033[0m

# Compile everything
all: $(NAME)

# Compile dprintf
$(PRINTF):
	@$(MAKE) --silent -C dprintf

# Create archive
$(NAME): $(OBJS) $(PRINTF)
	@$(AR) $(ARFLAGS) $(NAME) $(OBJS)
	@echo "$(GREEN)Archive created successfully!$(RESET)"

# Compile source files
%.o: %.c
	@$(CC) $(CFLAGS) -c $< -o $@

# Delete object files
clean:
	@rm -f $(OBJS)
	@$(MAKE) --silent -C dprintf clean
	@echo "$(YELLOW)Objects successfully deleted!$(RESET)"

# Delete objects and archive
fclean: clean
	@rm -f $(NAME)
	@$(MAKE) --silent -C dprintf fclean
	@echo "$(RED)Archive successfully deleted!$(RESET)"

# Rebuild everything
re: fclean all

.PHONY: all clean fclean re