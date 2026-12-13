# binarios de sistema
export PATH=$PATH:/usr/local/sbin:/usr/sbin:/sbin

# fnm
FNM_PATH="/home/kevin/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell bash)"
fi

# golang
export PATH=$PATH:/usr/local/go/bin
export PATH="$PATH:$(go env GOPATH)/bin"

# rust
. "$HOME/.cargo/env"

# nvim
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
alias nn="nvim"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# uv
. "$HOME/.local/bin/env"
eval "$(uv generate-shell-completion bash)"
eval "$(uvx --generate-shell-completion bash)"

# fzf
alias ff='fzf --height=70% --layout=reverse --border=rounded --cycle --preview="batcat --color=always --style=numbers --paging=never {}" --preview-window=right:65% --preview-window=wrap'

# bat / batcat
alias bat='batcat --paging=never --style=full'
alias batl='batcat --paging=always --style=full'

# lsd
alias l='lsd'          
alias ll='lsd -l'   # vista larga
alias la='lsd -a'   # Muestra archivos ocultos
alias lla='lsd -lah' # Lista larga + ocultos
alias lt='lsd --tree' # Vista de árbol

# starship
eval "$(starship init bash)"

# sqlite3
export PATH="$PATH:/opt/sqlite3"

#Java
export JAVA_HOME=/opt/java/jdk-25.0.5+8
export PATH=$JAVA_HOME/bin:$PATH

# vcpkg
export VCPKG_ROOT="$HOME/vcpkg"
export PATH="$VCPKG_ROOT:$PATH"
export VCPKG_DISABLE_METRICS=1
export VCPKG_DEFAULT_TRIPLET=x64-linux

# alias docker
# Solo corriendo
alias dps='docker ps --format="ID:\t{{.ID}}\nName:\t{{.Names}}\nImage:\t{{.Image}}\nPorts:\t{{.Ports}}\nStatus:\t{{.Status}}\nNetwork:\t{{.Networks}}\n----------"'

# Todos (corriendo + parados)
alias dpsa='docker ps -a --format="ID:\t{{.ID}}\nName:\t{{.Names}}\nImage:\t{{.Image}}\nPorts:\t{{.Ports}}\nStatus:\t{{.Status}}\nNetwork:\t{{.Networks}}\n--------"'

# Solo parados (exited)
alias dpsstop='docker ps -a --filter status=exited --format="ID:\t{{.ID}}\nName:\t{{.Names}}\nImage:\t{{.Image}}\nPorts:\t{{.Ports}}\nStatus:\t{{.Status}}\nNetwork:\t{{.Networks}}\n--------"'
