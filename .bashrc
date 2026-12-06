# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
# /etc/omarchy.conf is written by omarchy-dev-link. When absent, force the
# package default instead of preserving a stale inherited dev-link value before
# we decide which rc file to source.
if [[ -f /etc/omarchy.conf ]]; then
  source /etc/omarchy.conf
  export OMARCHY_PATH="${OMARCHY_PATH:-/usr/share/omarchy}"
else
  export OMARCHY_PATH=/usr/share/omarchy
fi
source "$OMARCHY_PATH/default/bash/rc"

source ~/dotfiles/bash/bash_profile
export PATH="$HOME/.config/composer/vendor/bin:$PATH"
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk
export PATH=$JAVA_HOME/bin:$PATH

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# adb
export PATH=$PATH:~/Android/Sdk/platform-tools

# cargo
export PATH="$HOME/.cargo/bin:$PATH"
. "$HOME/.cargo/env"

# force zed to use dgpu
#export MESA_VK_DEVICE_SELECT=1c8d zed
export ZED_DEVICE_ID=0x1c8d zed
