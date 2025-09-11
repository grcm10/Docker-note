FROM manjarolinux/base:latest

ARG BUILDERNAME=builder
ARG USERNAME="Your Name"

RUN pacman-mirrors -c Japan,United_States\
&& pacman -Sy\
&& pacman -Syu --noconfirm --needed git sudo wget nano go base-devel
RUN usermod -l ${USERNAME} ${BUILDERNAME}\
&& groupmod -n ${USERNAME} ${BUILDERNAME}\
&& usermod -d /home/${USERNAME} -m ${USERNAME}
RUN usermod -aG wheel ${USERNAME}\
&& passwd -d ${USERNAME}\
&& printf "%%wheel ALL=(ALL) NOPASSWD:ALL\n" | tee -a /etc/sudoers.d/wheel\
&& printf "[user]\ndefault=${USERNAME}\n" | tee /etc/wsl.conf

RUN localedef -f UTF-8 -i ja_JP ja_JP.UTF-8
ENV LANG="ja_JP.UTF-8" \
LANGUAGE="ja_JP:ja" \
LC_ALL="ja_JP.UTF-8"

USER ${USERNAME}

RUN cd \
&& git clone https://aur.archlinux.org/yay-bin.git \
&& cd yay-bin\
&& makepkg -si --noconfirm\
&& cd .. \
&& rm -rf ./yay-bin

WORKDIR /home/${USERNAME}
