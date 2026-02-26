# <cible> : <dependances>
#	<commandes>*/
#*.o : *.c
#	gcc -o main.o main.c
#
#all : prog

### SOURCES ###
 
CFILES = ./ft_bzero.c ./ft_toupper.c ./ft_tolower.c ./ft_strrchr.c \
./ft_atoi.c ./ft_isalnum.c ./ft_isalpha.c ./ft_isascii.c \
./ft_isdigit.c ./ft_strdup.c ./ft_memset.c ./ft_strchr.c \
./ft_memmove.c ./ft_memcpy.c ./ft_strlen.c ./ft_isprint.c \
./ft_strlcpy.c ./ft_strlcat.c ./ft_strncmp.c ./ft_memcmp.c ./ft_strnstr.c \
./ft_strjoin.c ./ft_substr.c ./ft_strtrim.c ./ft_calloc.c ./ft_memchr.c \
./ft_putstr_fd.c ./ft_putendl_fd.c ./ft_putnbr_fd.c ./ft_putchar_fd.c \
./ft_strtrim.c ./ft_strmapi.c ./ft_striteri.c ./ft_split.c ./ft_itoa.c \

COBJETS = $(CFILES:.c=.o)
### ARGUMENTS ###

CC = cc
CFLAGS = -Wall -Werror -Wextra
NAME = libft.a

### REGLES ###

all : $(NAME)

$(NAME) : $(COBJETS)
	ar -rcs $@ $?

%.o : %.c
	$(CC) $(CFLAGS) -c $< -o $@


clean :
	rm -rf *.o

fclean : clean
	rm -rf $(NAME)

re : fclean all

.PHONY : all clean fclean re

# $@ mom cible
# $< nom premiere dependance
# $^ liste dependances
# $* nom du fichier sans son extention 
#