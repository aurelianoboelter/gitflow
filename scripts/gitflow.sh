#!/usr/bin/env bash
# Auxiliar simples de GitFlow sem dependências.
# Uso: gitflow.sh <feature|release|hotfix> <start|finish> <nome|versão>
set -euo pipefail

MAIN=main
DEVELOP=develop
tipo="${1:-}"; acao="${2:-}"; nome="${3:-}"

uso() { echo "Uso: $0 <feature|release|hotfix> <start|finish> <nome|versão>"; exit 1; }
[[ -z "$tipo" || -z "$acao" || -z "$nome" ]] && uso

branch="$tipo/$nome"

git diff --quiet && git diff --cached --quiet || { echo "Erro: há alterações não commitadas."; exit 1; }

case "$tipo:$acao" in
  feature:start)
    git checkout "$DEVELOP" && git checkout -b "$branch" ;;
  feature:finish)
    git checkout "$DEVELOP"
    git merge --no-ff "$branch" -m "Merge $branch em $DEVELOP"
    git branch -d "$branch" ;;
  release:start)
    git checkout "$DEVELOP" && git checkout -b "$branch"
    echo "$nome" > VERSION
    git commit -am "chore: bump versão para $nome" ;;
  hotfix:start)
    git checkout "$MAIN" && git checkout -b "$branch"
    echo "$nome" > VERSION
    git commit -am "chore: bump versão para $nome" ;;
  release:finish|hotfix:finish)
    git checkout "$MAIN"
    git merge --no-ff "$branch" -m "Merge $branch em $MAIN"
    git tag -a "v$nome" -m "Versão $nome"
    git checkout "$DEVELOP"
    git merge --no-ff "$branch" -m "Merge $branch em $DEVELOP"
    git branch -d "$branch"
    echo "Pronto. Envie com: git push origin $MAIN $DEVELOP --tags" ;;
  *) uso ;;
esac
