# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: user <marvin@42.fr>                        +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2023/08/11 18:39:55 by user              #+#    #+#              #
#    Updated: 2024/01/02 13:56:58 by alvjimen         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #


MAKEFLAGS				:=	--no-print-directory
## ANSI
CSI						:=	\033[
FOREGROUND				:=	3
BACKGROUND				:=	4
BLINK					:=	5
UNBLINK					:=	25
FOREGROUND_BRIGHT		:=	9
BACKGROUND_BRIGHT		:=	10
FORE/BACKGROUND_SET		:=	8
						#red_number 0-255;green_number 0-255; blue_number 0-255;
RGB						:=	;2;#255;0;0
3-4BITS					:=	:5:#nm
BLACK					:=	0
RED						:=	1
GREEN					:=	2
YELLOW					:=	3
BLUE					:=	4
MAGENTA					:=	5
LIGHT_BLUE				:=	6
END						:=	m
#END ANSI
SHELL					:=	/bin/sh
DIR_DUP					=	mkdir -p $(@D)
END-RULE				=	@echo "$(CSI)$(BLINK)$(END)🎉🎊$(CSI)$(UNBLINK)$(END)$(CSI)$(FOREGROUND)$(GREEN)$(END) $@ $(CSI)$(END)$(CSI)$(BLINK)$(END)🎊$(CSI)$(UNBLINK)$(END)"
ifeq ($(shell uname), Linux)
	DOCKERCOMPOSE:=docker compose
else
	DOCKERCOMPOSE:=docker-compose
endif

COMPOSE					:= srcs/docker-compose.yml
BCOMPOSE					:= srcs/requirements/bonus/docker-compose.yml

all: up

config:
	$(DOCKERCOMPOSE) -f $(COMPOSE) config
up:
	mkdir -p /home/alvjimen/data/srcs_wordpress /home/alvjimen/data/srcs_database
	$(DOCKERCOMPOSE) -f $(COMPOSE) up --build
upd:
	mkdir -p ~/data/srcs_wordpress ~/data/srcs_database
	$(DOCKERCOMPOSE) -f $(COMPOSE) up --build -d
tls:
	wget --secure-protocol=TLSv1_2 https://alvjimen.42.fr --no-check-certificate && rm index.html
	wget --secure-protocol=TLSv1_3 https://alvjimen.42.fr --no-check-certificate && rm index.html
	echo "This should give an error"
	wget --secure-protocol=SSLv2 https://alvjimen.42.fr --no-check-certificate && rm index.html
	wget http://alvjimen.42.fr && rm index.html


clean:
	$(DOCKERCOMPOSE) -f $(COMPOSE) down --volumes
	$(DOCKERCOMPOSE) -f $(BCOMPOSE) down --volumes
	rm -rf /home/alvjimen/data/srcs_*/

fclean: clean
	docker container prune -f
	docker system prune -af

bonus:
	mkdir -p /home/alvjimen/data/srcs_bonus_wordpress /home/alvjimen/data/srcs_bonus_database /home/alvjimen/data/srcs_bonus_adminer /home/alvjimen/data/srcs_bonus_portainer
	$(DOCKERCOMPOSE) -f $(BCOMPOSE) up --build

.PHONY: all up clean fclean config tls
