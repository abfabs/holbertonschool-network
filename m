#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <commit-message>"
  exit 1
fi

unset GIT_ASKPASS
unset SSH_ASKPASS
unset VSCODE_GIT_IPC_HANDLE
unset VSCODE_GIT_ASKPASS_NODE
unset VSCODE_GIT_ASKPASS_MAIN
unset VSCODE_GIT_ASKPASS_EXTRA_ARGS
export GIT_TERMINAL_PROMPT=1

git add .
git commit -m "$1"
git push
