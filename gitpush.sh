#!/bin/bash

# Verifica se é um repositório Git
if [ ! -d ".git" ]; then
    echo "❌ Isso não é um repositório Git."
    exit 1
fi

# Pergunta a mensagem do commit
read -p "Digite a mensagem do commit: " mensagem

# Adiciona arquivos
git add .

# Commit
git commit -m "$mensagem"

# Verifica se o commit funcionou
if [ $? -ne 0 ]; then
    echo "❌ Erro ao fazer commit."
    exit 1
fi

# Push
git push

# Verifica se o push funcionou
if [ $? -eq 0 ]; then
    echo "✅ Push enviado com sucesso!"
else
    echo "❌ Erro ao enviar para o GitHub."
fi
