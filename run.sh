#!/bin/bash

# Script para executar a aplicação Spring Boot de forma prática
# Projeto: API de Gerenciamento de Tarefas
# Autor: GitHub Copilot

echo "=========================================="
echo "🚀 Iniciando API de Gerenciamento de Tarefas"
echo "=========================================="
echo ""

# Verificar se estamos no diretório correto
if [ ! -f "pom.xml" ]; then
    echo "❌ Erro: Arquivo pom.xml não encontrado!"
    echo "Certifique-se de executar este script no diretório raiz do projeto."
    exit 1
fi

# Verificar se Maven está instalado
if ! command -v mvn &> /dev/null; then
    echo "❌ Erro: Maven não está instalado ou não está no PATH!"
    echo "Instale o Maven e tente novamente."
    exit 1
fi

echo "📦 Verificando dependências e compilando..."
echo ""

# Executar a aplicação
mvn spring-boot:run

echo ""
echo "=========================================="
echo "✅ Aplicação finalizada!"
echo "=========================================="
