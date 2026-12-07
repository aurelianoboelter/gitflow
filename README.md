# Projeto Básico com GitFlow

Projeto de exemplo para demonstrar o fluxo de branches **GitFlow**.

## Branches

| Branch | Origem | Merge em | Função |
|---|---|---|---|
| `main` | — | — | Código em produção. Cada merge recebe uma tag de versão. |
| `develop` | `main` | — | Integração das funcionalidades para a próxima versão. |
| `feature/*` | `develop` | `develop` | Novas funcionalidades. |
| `release/*` | `develop` | `main` e `develop` | Preparação de versão (ajustes finais, versão, changelog). |
| `hotfix/*` | `main` | `main` e `develop` | Correções urgentes em produção. |

```
main     ──●──────────────────●────────●──
            \                / \      / (v1.0.1)
develop      ●──●──────●───●───●────●──
                 \    /   \  /
feature/login     ●──●     \/
                      release/1.0.0
```

## Fluxo com comandos Git puros

### Feature
```bash
git checkout develop
git checkout -b feature/minha-feature
# ... commits ...
git checkout develop
git merge --no-ff feature/minha-feature
git branch -d feature/minha-feature
```

### Release
```bash
git checkout develop
git checkout -b release/1.1.0
# ajustar VERSION e CHANGELOG.md
git checkout main
git merge --no-ff release/1.1.0
git tag -a v1.1.0 -m "Versão 1.1.0"
git checkout develop
git merge --no-ff release/1.1.0
git branch -d release/1.1.0
```

### Hotfix
```bash
git checkout main
git checkout -b hotfix/1.1.1
# ... correção ...
git checkout main
git merge --no-ff hotfix/1.1.1
git tag -a v1.1.1 -m "Versão 1.1.1"
git checkout develop
git merge --no-ff hotfix/1.1.1
git branch -d hotfix/1.1.1
```

## Usando a extensão git-flow (opcional)

```bash
# instalar: apt install git-flow  |  brew install git-flow-avh
git flow init -d
git flow feature start minha-feature
git flow feature finish minha-feature
git flow release start 1.1.0
git flow release finish 1.1.0
git flow hotfix start 1.1.1
git flow hotfix finish 1.1.1
```

## Script auxiliar

`scripts/gitflow.sh` automatiza os passos acima sem precisar da extensão:

```bash
./scripts/gitflow.sh feature start login
./scripts/gitflow.sh feature finish login
./scripts/gitflow.sh release start 1.2.0
./scripts/gitflow.sh release finish 1.2.0
./scripts/gitflow.sh hotfix start 1.2.1
./scripts/gitflow.sh hotfix finish 1.2.1
```

## Convenções

- Commits no padrão [Conventional Commits](https://www.conventionalcommits.org/pt-br/): `feat:`, `fix:`, `docs:`, `chore:`…
- Versionamento [SemVer](https://semver.org/lang/pt-BR/): `MAJOR.MINOR.PATCH`.
- Sempre `--no-ff` nos merges, para manter o histórico das branches visível.
- Proteja `main` e `develop` no GitHub/GitLab (merge só via Pull Request).

## Ver o histórico

```bash
git log --oneline --graph --all --decorate
```

## Ver o começando a usar

```bash

# 1. Ignorar mudanças de permissão de arquivo (o Windows altera sozinho)
git config core.fileMode false

# 2. Conferir que não há nada pendente (a saída deve vir vazia)
git status --short

# 3. Enviar a develop para o remoto (hoje ela só existe na sua máquina)
git push -u origin develop
git push origin main --tags

```
Hoje o git status mostra scripts/gitflow.sh alterado só por causa da permissão do arquivo. O primeiro comando resolve isso, e sem ele o script se recusa a rodar.

## Passo 3: sua primeira feature


```bash
# Criar a branch a partir da develop
bash scripts/gitflow.sh feature start minha-feature

# Trabalhar e commitar normalmente, quantas vezes precisar
git add .
git commit -m "feat: descrição do que foi feito"

# Terminar: junta na develop e apaga a branch
bash scripts/gitflow.sh feature finish minha-feature

git push origin develop
```

## Passo 4: lançar uma versão

```bash
bash scripts/gitflow.sh release start 1.1.0    # já grava 1.1.0 no arquivo VERSION

# Atualizar o CHANGELOG.md e commitar
git commit -am "docs: changelog da versão 1.1.0"

bash scripts/gitflow.sh release finish 1.1.0   # junta na main e na develop, cria a tag v1.1.0
git push origin main develop --tags
```

## Passo 5: corrigir algo urgente em produção


```bash
bash scripts/gitflow.sh hotfix start 1.1.1

# Fazer a correção e commitar
git commit -am "fix: descrição da correção"

bash scripts/gitflow.sh hotfix finish 1.1.1
git push origin main develop --tags
```

## Passo 6: acompanhar o histórico

```bash
git log --oneline --graph --all --decorate
```
