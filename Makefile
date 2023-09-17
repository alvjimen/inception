# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: user <marvin@42.fr>                        +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2023/08/11 18:39:55 by user              #+#    #+#              #
#    Updated: 2023/09/17 14:09:02 by user             ###   ########.fr        #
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

COMPOSE					:= srcs/docker-compose.yml
BCOMPOSE					:= srcs_bonus/docker-compose.yml

all: up

config:
	docker compose -f $(COMPOSE) config
up:
	mkdir -p ~/data/srcs_wordpress ~/data/srcs_database
	docker compose -f $(COMPOSE) up --build
upd:
	mkdir -p ~/data/srcs_wordpress ~/data/srcs_database
	docker compose -f $(COMPOSE) up --build -d
tls:
	wget --secure-protocol=TLSv1_2 https://alvjimen.42.fr --no-check-certificate && rm index.html
	wget --secure-protocol=TLSv1_3 https://alvjimen.42.fr --no-check-certificate && rm index.html
	echo "This should give an error"
	wget --secure-protocol=SSLv2 https://alvjimen.42.fr --no-check-certificate && rm index.html
	wget http://alvjimen.42.fr && rm index.html


clean:
	docker compose -f $(COMPOSE) down --volumes
	docker compose -f $(BCOMPOSE) down --volumes
	sudo rm -rf ~/data/srcs_*/*

fclean: clean
	docker container prune -f
	docker system prune -af

bonus:
	mkdir -p ~/data/srcs_bonus_wordpress ~/data/srcs_bonus_database ~/data/srcs_bonus_adminer
	docker compose -f $(BCOMPOSE) up --build

.PHONY: all up clean fclean config tls
