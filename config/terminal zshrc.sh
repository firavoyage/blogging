# Shell Settings

# normalize terminal value, merge values of the same type to silence tput false positives
if [ -z "$TERM" ] || [ "$TERM" = "unknown" ]; then
    export TERM=dumb
fi

setopt interactive_comments
setopt POSIX_BUILTINS # reliable and predictable, fix "command cd" not found in zsh

# set up the prompt
autoload -Uz promptinit
promptinit
prompt adam1

base_prompt='%K{blue}%k '

setopt histignorealldups sharehistory

# use emacs keybindings even if our editor is set to vi
bindkey -e

# keep 10000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

# use modern completion system
autoload -Uz compinit
compinit -C

# disable history expansion (!ls -> the latest ls command)
unsetopt BANG_HIST

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# Plugins / Completions

# fish-like autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# syntax highlighting
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

bindkey '\t' autosuggest-accept

# bun completions
[ -s "/home/fira/.bun/_bun" ] && source "/home/fira/.bun/_bun"

# load secrets
if [ -f "$HOME/.zshrc.private" ]; then
  source "$HOME/.zshrc.private"
fi

# Proxies

export HTTP_PROXY="http://127.0.0.1:7890"
export HTTPS_PROXY="http://127.0.0.1:7890"
export ALL_PROXY="socks5://127.0.0.1:7890"

# Functions & Aliases

alias apt='sudo apt -y'

alias snap='sudo snap'

alias fd='fdfind'

alias nano='code'

alias docker='sudo docker'

alias claude='claude --dangerously-skip-permissions'

alias npm='b'
# alias npm='pnpm'
# npm(){
#   echo 'use pnpm instead'
# }

alias npx='pnpx'

alias i='pnpm init --bare'

# alias b='b --preserve-symlinks'

# inspired by whoami
whereami() {
  pwd
}

repo_save() {
  cd ~/Documents

  cd f
  git add .
  git commit -m '.' || true
  cd ..

  cd resources
  git add .
  git commit -m '.' || true
  cd ..

  cd blogging
  git add .
  git commit -m '.' || true
  cd ..

  cd memories
  git add .
  git commit -m '.' || true
  cd ..

  cd school
  git add .
  git commit -m '.' || true
  cd ..

  cd university
  git add .
  git commit -m '.' || true
  cd ..

  cd fonts
  git add .
  git commit -m '.' || true
  cd ~
}

repo_sync() {
  # set -e  # no need to stop, rather push more, not less
  echo "Starting push..."

  cd ~/Documents

  cd f
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd resources
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd blogging
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd memories
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd school
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd university
  git push -f g
  git push -f a
  git push -f e
  cd ..

  cd fonts
  git push -f g
  git push -f e
  cd ~

  echo "Push completed successfully."
}

sound() {
  cd /usr/local/bin || return
  sndcpy
}

phone() {
  # adb kill-server
  # adb start-server

  # sleep 1

  # # mute media
  # adb shell cmd media_session volume --stream 3 --set 0

  # start scrcpy in background
  scrcpy --fullscreen --turn-screen-off --power-off-on-close --screen-off-timeout=600 --window-title "phone" &

  # capture sound
  # sleep 5
  # sound
}

# # tsx with env
# tsxe() {
#   local current_dir="$PWD"
#   local env_path=""

#   while [[ "$current_dir" != "/" ]]; do
#     if [[ -f "$current_dir/.env" ]]; then
#       env_path="$current_dir/.env"
#       break
#     fi
#     current_dir=$(dirname "$current_dir")
#   done

#   if [[ -n "$env_path" ]]; then
#     tsx --env-file="$env_path" "$@"
#   else
#     tsx "$@"
#   fi
# }

# # bun with config on parent folders
# bun_root_run() {
#     local dir="$PWD"
#     # Search upwards from current folder until hitting system root
#     while [ "$dir" != "" ] && [ "$dir" != "/" ]; do
#         if [ -f "$dir/bunfig.toml" ]; then
#             # Found it! Execute bun passing the specific configuration path
#             bun --config="$dir/bunfig.toml" "$@"
#             return $?
#         fi
#         dir=$(dirname "$dir")
#     done
#     # Fallback: execute standard bun if no bunfig.toml file exists upstream
#     bun "$@"
# }
# 
# alias br="bun_root_run"

riptmux(){
  local reset=$(tput sgr0)
  
  local bold=$(tput bold)
  local italic=$(tput sitm)
  local underline=$(tput smul)

  local black=$(tput setaf 0)
  local red=$(tput setaf 1)
  local green=$(tput setaf 2)
  local yellow=$(tput setaf 3)
  local blue=$(tput setaf 4)
  local magenta=$(tput setaf 5)
  local cyan=$(tput setaf 6)
  local white=$(tput setaf 7)
  
  local bright_black=$(tput setaf 8)
  local bright_red=$(tput setaf 9)
  local bright_green=$(tput setaf 10)
  local bright_yellow=$(tput setaf 11)
  local bright_blue=$(tput setaf 12)
  local bright_magenta=$(tput setaf 13)
  local bright_cyan=$(tput setaf 14)
  local bright_white=$(tput setaf 15)

  local heading="$bold$bright_green"
  local cmd="$bold$bright_cyan" # command or flag
  local arg="$cyan" # argument

  local version="tmux 0.6 (2026.09.21)"
  local help=$(cat <<- EOF | sed 's/^  //'
  Run and manage background daemons

  ${heading}Usage:${reset} 
    ${cmd}tmux${reset}                  Start a new terminal
    ${cmd}tmux${reset} ${arg}<name>${reset}           Start a new named terminal or attach if existing
    ${cmd}tmux${reset} ${arg}<command>${reset}        Perform an action
    ${cmd}tmux${reset} ${arg}[flag]${reset}           Check version or help

  ${heading}Commands:${reset}
    ${cmd}l${reset}, ${cmd}ls${reset}                 List all sessions
    ${cmd}a${reset} ${arg}[name]${reset}              Back to the last (or a named) session
    ${cmd}clear${reset}                 Clear inactive sessions of last command finished
    ${cmd}kill${reset}, ${cmd}rm${reset} ${arg}<name>${reset}       Kill a session
    ${cmd}rename${reset} ${arg}<old>${reset} ${arg}<new>${reset}    Rename a session

  ${heading}Options:${reset}
    ${cmd}-v${reset}, ${cmd}--version${reset}         Print version
    ${cmd}-h${reset}, ${cmd}--help${reset}            Print help

  Use ctrl+b d to detach from a session
	EOF
  # Use exit to close and remove the session
	)

  if test $# -eq 0; then
    command tmux
  elif test $# -eq 1; then
    if test $1 = "ls" -o $1 = "l"; then
      command tmux ls
    elif test $1 = "a"; then
      command tmux a
    elif test $1 = "clear"; then
      # Loop through all active tmux session names
      for s in $(command tmux ls -F '#{session_name}' 2>/dev/null); do
          # Count the number of active child processes running in this session
          child_process_count=$(command tmux list-panes -t "$s" -F '#{pane_pid}' | xargs -I {} pgrep -P {} | wc -l)

          # If the count is 0, nothing is running except the idle shell prompt
          if [ "$child_process_count" -eq 0 ]; then
              # echo "Killing idle session: $s"
              command tmux kill-session -t "$s"
          else
              # echo "Keeping active session: $s"
          fi
      done
    elif test $1 = "--help" -o $1 = "-h"; then
      echo $help
    elif test $1 = "--version" -o $1 = "-v"; then
      echo $version
    else
      # create a named session
      command tmux new -A -s $1
    fi
  elif test $# -eq 2 -a $1 = "a"; then
    command tmux a -t $2
  elif test $# -eq 2 -a $1 = "kill"; then
    command tmux kill-session -t $2
  elif test $# -eq 2 -a $1 = "rm"; then
    command tmux kill-session -t $2
  elif test $# -eq 3 -a $1 = "rename"; then
    command tmux rename-session -t $2 $3
  else
    echo $help
    # echo "no arg to tmux, one arg to have a named tmux session"
  fi
}

alias tmux='riptmux'

alias e='exit'

link(){
  local reset=$(tput sgr0)
  local bold=$(tput bold)
  local italic=$(tput sitm)
  local underline=$(tput smul)
  local heading=""
  # local heading=$italic
  # local heading=$underline

  local version="link 0.0 (2026.07.12)"
  local help=$(cat <<- EOF | sed 's/^  //'
  Create and check symlinks

  ${bold}${heading}Usage:${reset}
    ${bold}link${reset} <source> <target>    Create symlink
    ${bold}link${reset} <target>             Check symlink
    ${bold}link${reset} [flag]               Check version or help

  ${bold}${heading}Options:${reset}
    ${bold}-v, --version${reset}             Print version
    ${bold}-h, --help${reset}                Print help
	EOF
	)

  if test $# -eq 1; then
    if test $1 = "--help" -o $1 = "-h"; then
      echo $help
    elif test $1 = "--version" -o $1 = "-v"; then
      echo $version
    else
      ls -l $1
    fi
  elif test $# -eq 2; then
      ln -snf $1 $2
  else
    echo $help
  fi
}

normalize(){
  local reset=$(tput sgr0)
  local bold=$(tput bold)
  local italic=$(tput sitm)
  local underline=$(tput smul)
  local heading=""
  # local heading=$italic
  # local heading=$underline

  local version="normalize 0.1 (2026.07.13)"
  # no need to explain options or give examples i guess
  local help=$(cat <<- EOF | sed 's/^  //'
  Make a shell script executable

  ${bold}${heading}Usage:${reset} ${bold}normalize${reset} <script>

  ${bold}${heading}Options:${reset}
    ${bold}-v, --version${reset}         Print version
    ${bold}-h, --help${reset}            Print help
	EOF
	)

  if test $# -eq 1; then
    if test $1 = "--help" -o $1 = "-h"; then
      echo $help
    elif test $1 = "--version" -o $1 = "-v"; then
      echo $version
    else
      chmod +x $1
    fi
  else
    echo $help
  fi
}

alias count='ocloc'

to_mp3(){
  local reset=$(tput sgr0)
  
  local bold=$(tput bold)
  local italic=$(tput sitm)
  local underline=$(tput smul)

  local black=$(tput setaf 0)
  local red=$(tput setaf 1)
  local green=$(tput setaf 2)
  local yellow=$(tput setaf 3)
  local blue=$(tput setaf 4)
  local magenta=$(tput setaf 5)
  local cyan=$(tput setaf 6)
  local white=$(tput setaf 7)
  
  local bright_black=$(tput setaf 8)
  local bright_red=$(tput setaf 9)
  local bright_green=$(tput setaf 10)
  local bright_yellow=$(tput setaf 11)
  local bright_blue=$(tput setaf 12)
  local bright_magenta=$(tput setaf 13)
  local bright_cyan=$(tput setaf 14)
  local bright_white=$(tput setaf 15)

  local heading="$bold$bright_green"
  local cmd="$bold$bright_cyan" # command or flag/option
  local arg="$cyan" # argument

  local version="to_mp3 0.0 (2026.07.15)"
  local help=$(cat <<- EOF | sed 's/^  //'
  Convert something to mp3

  ${heading}Usage:${reset} ${cmd}to_mp3${reset} ${arg}<file>${reset}

  ${heading}Options:${reset}
    ${cmd}-v${reset}, ${cmd}--version${reset}    Print version
    ${cmd}-h${reset}, ${cmd}--help${reset}       Print help
	EOF
	)

  if test $# -eq 1; then
    if test $1 = "--help" -o $1 = "-h"; then
      echo $help
    elif test $1 = "--version" -o $1 = "-v"; then
      echo $version
    else
      ffmpeg -i "$1" -vn -c:a libmp3lame -b:a 192k "${1%.*}.mp3"
    fi
  else
    echo $help
  fi
}

cd(){
  local reset=$(tput sgr0)
  
  local bold=$(tput bold)
  local italic=$(tput sitm)
  local underline=$(tput smul)

  local black=$(tput setaf 0)
  local red=$(tput setaf 1)
  local green=$(tput setaf 2)
  local yellow=$(tput setaf 3)
  local blue=$(tput setaf 4)
  local magenta=$(tput setaf 5)
  local cyan=$(tput setaf 6)
  local white=$(tput setaf 7)
  
  local bright_black=$(tput setaf 8)
  local bright_red=$(tput setaf 9)
  local bright_green=$(tput setaf 10)
  local bright_yellow=$(tput setaf 11)
  local bright_blue=$(tput setaf 12)
  local bright_magenta=$(tput setaf 13)
  local bright_cyan=$(tput setaf 14)
  local bright_white=$(tput setaf 15)

  local heading="$bold$bright_green"
  local cmd="$bold$bright_cyan" # command or flag/option
  local arg="$cyan" # argument

  local version="cd 0.0 (2026.08.06)"
  local help=$(cat <<- EOF | sed 's/^  //'
  Navigate filesystem

  ${heading}Usage:${reset}
    ${cmd}cd${reset} ${arg}<location>${reset}       Navigate somewhere
    ${cmd}cd${reset} ${arg}<location...>${reset}    Join args with a space and navigate there
    ${cmd}cd${reset} ${arg}[flag]${reset}           Check version or help

  ${heading}Options:${reset}
    ${cmd}-v${reset}, ${cmd}--version${reset}    Print version
    ${cmd}-h${reset}, ${cmd}--help${reset}       Print help
	EOF
	)

  if test $# -eq 0; then
    echo $help
  elif test $# -eq 1; then
    if test $1 = "--help" -o $1 = "-h"; then
      echo $help
    elif test $1 = "--version" -o $1 = "-v"; then
      echo $version
    else
      command cd "$*"
    fi
  else
    command cd "$*"
  fi
}

alias pip='uv pip install'

alias dl='yt-dlp'

alias py='python3'
alias python='python3'

alias rb='irb'
alias ruby='irb'

alias js='node'

alias mkpath='mkdir -p'
alias rmtree='rm -rf'

alias clean='strip-hints --inplace' # remove py type sig

# alias g++="g++-14"
alias compile='g++ -std=c++23'

solve_py(){
  filename=$1.py
  template='template.py'

  cp --update=none $template $filename

  # open "$filename"
  code -g $filename:$(grep -n "  pass" $filename | tail -n 1 | cut -d: -f1):7
}

solve_cpp(){
  filename=$1.cpp
  template='../template.cpp'

  cp --update=none $template $filename && code -g $filename:$(grep -n "// solution" $filename | tail -n 1 | cut -d: -f1):12

  # open "$filename"
}

alias solve='solve_cpp'

alias s='solve'

# check(){
#   problem=$1
#   filename="$problem.cpp"
#   build_filename="$HOME/.cache/$problem.cpp"
#   input_file="$problem.in"
#   output_file="$problem.out"
#   answer_file="$problem.ans"

#   compile "$filename" -o "$build_filename" && "$build_filename" < "$input_file" > "$output_file" || return 1

#   # diff exits with 0 if files are identical, 1 if they differ
#   if diff -w -B --strip-trailing-cr -q "$output_file" "$answer_file" > /dev/null; then
#     # echo "$problem: passed"
#     echo "passed"
#   else
#     cat "$input_file"
#     echo ''
#     # echo "$problem: failed"
#     diff -w -B --strip-trailing-cr -y "$output_file" "$answer_file"
#   fi
# }

check() {
  local problem=$1
  local filename="$problem.cpp"
  local build_dir="$HOME/.cache"
  local build_filename="$build_dir/$problem"

  # Ensure cache directory exists
  mkdir -p "$build_dir"

  # Compile once before running tests
  if ! compile "$filename" -o "$build_filename"; then
    echo "Compilation failed for $filename"
    return 1
  fi

  # Find all input files ($problem.in and $problem.*.in)
  local input_files=()
  [[ -f "$problem.in" ]] && input_files+=("$problem.in")

  # Zsh equivalent of nullglob using local function scope
  () {
    setopt LOCAL_OPTIONS NULL_GLOB
    local f
    for f in "$problem."*.in; do
      input_files+=("$f")
    done
  }

  if [ ${#input_files[@]} -eq 0 ]; then
    echo "No test cases found for '$problem'."
    return 1
  fi

  local all_passed=0

  # Run and test all found test cases
  for input_file in "${input_files[@]}"; do
    local prefix="${input_file%.in}"
    local output_file="$HOME/.cache/$prefix.out"
    local answer_file="$prefix.ans"
    local test_name=$(basename "$input_file")

    if [ ! -f "$answer_file" ]; then
      echo "[$test_name] Warning: Answer file $answer_file not found, skipping."
      continue
    fi

    # Execute program
    if ! "$build_filename" < "$input_file" > "$output_file"; then
      echo "[$test_name]: Runtime Error"
      all_passed=1
      continue
    fi

    # Compare output with answer
    if diff -w -B --strip-trailing-cr -q "$output_file" "$answer_file" > /dev/null; then
      # Silent on pass for individual tests
      continue
    else
      # echo "[$test_name]: failed"
      echo "--- Input ---"
      cat "$input_file"
      echo -e "\n--- Diff ---"
      diff -w -B --strip-trailing-cr -y "$output_file" "$answer_file"
      echo ""
      # echo "-----------------------------------"
      all_passed=1
    fi
  done

  if [ $all_passed -eq 0 ]; then
    echo "passed"
    return 0
  else
    return 1
  fi
}

touch_samples(){
  input_file="$1.in"
  answer_file="$1.ans"

  touch $input_file
  touch $answer_file
  code $answer_file
  code $input_file
}

alias t='touch_samples'

check_port(){
  port=$1

  sudo ss -tulpn | grep ":$port"
}

run_script(){
  if test $# -eq 0; then
    command r
  else
    script=$1
    b run $script
  fi
  # if test $# -eq 0; then
  #   command r
  # elif test $# -eq 1; then
  #   script=$1
  #   b run $script
  # fi
}

alias r='run_script'

vps() {
  SSHPASS="$vps_password" sshpass -e ssh "root@$vps_ip" "$@"
}

vps_sync() {
    SSHPASS="$vps_password" rsync \
        -avz --progress \
        -e "sshpass -e ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null" \
        "$1" "root@$vps_ip:$2"
}

# update_lib(){
#   name='lib'

#   # find the nearest parent node_modules directory
#   prev_current_dir="$PWD"

#   current_dir="$PWD"

#   while [[ "$current_dir" != "/" && ! -d "$current_dir/source" ]]; do
#     current_dir="$(dirname "$current_dir")"
#   done

#   node_modules_dir="$current_dir/source"
#   # while [[ "$current_dir" != "/" && ! -d "$current_dir/node_modules" ]]; do
#   #   current_dir="$(dirname "$current_dir")"
#   # done

#   # node_modules_dir="$current_dir/node_modules"

#   # prevent reverting to prev cached lib when adding new pkgs
#   bun_lock="$current_dir/bun.lock"
#   rm -f bun_lock

#   # move into the target folder
#   target_dir="$node_modules_dir/$name"
#   cd "$target_dir" || exit 1

#   # # remove everything except node_modules
#   # find . -mindepth 1 -maxdepth 1 ! -name "node_modules" -exec rm -rf -- {} +

#   # copy everything from the source folder except node_modules
#   source_dir="/home/fira/Documents/f/$name"

#   find "$source_dir" -mindepth 1 -maxdepth 1 ! -name "node_modules" \
#     -exec cp -a -t "$target_dir" -- {} +

#   cd $prev_current_dir

#   command tmux new-session -d "
#   name='lib' && 
#   export GIT_DIR="/home/fira/Documents/f/.git/.git_$name" && 
#   export GIT_WORK_TREE="/home/fira/Documents/f/$name" &&
#   git add . &&
#   git commit -m '.' || true &&
#   git push -f g
#   "

#   # command tmux new-session -d -s lib_sync "
#   # name='lib' && 
#   # export GIT_DIR="/home/fira/Documents/f/.git/.git_$name" && 
#   # export GIT_WORK_TREE="/home/fira/Documents/f/$name" &&
#   # git add . &&
#   # git commit -m '.' || true &&
#   # git push -f g &&
#   # exec zsh
#   # "

#   # (nohup zsh > /dev/null 2>&1 <<- 'EOF' &
#   # export GIT_DIR="/home/fira/Documents/f/.git/.git_$name"
#   # export GIT_WORK_TREE="/home/fira/Documents/f/$name"

#   # git add .
#   # git commit -m '.' || true

#   # git push -f g
# 	# EOF
#   # )
# }

update_lib_cleanly(){
  name='lib'

  export GIT_DIR="/home/fira/Documents/f/.git/.git_$name"
  export GIT_WORK_TREE="/home/fira/Documents/f/$name"

  git add .
  git commit -m '.' || true

  git push -f g

  # bun rm $name
  # bun add github:firahq/$name --force
}

scaffold(){
  cd /home/fira/Documents/f/scaffold
  rm -rf node_modules bun.lock
}

export PI_SKIP_VERSION_CHECK=1

alias p='pi'

# release
archive(){
  version=$1

  # find the nearest parent source directory
  current_dir="$PWD"

  repo_dir="$PWD"

  while [[ "$repo_dir" != "/" && ! -d "$repo_dir/source" ]]; do
    repo_dir="$(dirname "$repo_dir")"
  done

  cp -r "$repo_dir/source" "$repo_dir/archive/$version"

  if [[ -f "$repo_dir/changes.md" ]]; then
    perl -i -0777 -pe 's/\s*\z//' "$repo_dir/changes.md"
    printf '\n\n> %s <!-- %s -->\n' "$version" "$(date '+%Y-%m-%d %H:%M')" >> "$repo_dir/changes.md"
  fi
}

# Environment

export PATH="$HOME/.local/bin:$PATH"

# ollama
export OLLAMA_HOST=127.0.0.1:11434

# opencode
export PATH=/home/fira/.opencode/bin:$PATH

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/.local/bin"
export PATH="$PNPM_HOME:$PATH"

# nvm (slow, run after the first command to avoid eating input)
export NVM_DIR="$HOME/.nvm"
_nvm_loaded=0
_preload_nvm() {
  (( _nvm_loaded )) && return
  _nvm_loaded=1
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
}
autoload -Uz add-zsh-hook
add-zsh-hook preexec _preload_nvm

# pg
export PATH=/usr/lib/postgresql/16/bin:$PATH

# android
JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64

# openclaw
source "/home/fira/.openclaw/completions/openclaw.zsh"

# mise
# eval "$(mise activate zsh)" # it sometimes dumps noise even when you cd
export PATH="$HOME/.local/share/mise/shims:$PATH"

# dart
export PATH="$PATH:/usr/lib/dart/bin"

