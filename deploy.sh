#!/bin/bash

# ==========================================================================
# OptiRota & TimePulse AI - SCRIPT DE DEPLOY AUTOMÁTICO
# Versão: 1.1 - Consolidada
# ==========================================================================

set -e

# Cores para saída
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'
BOLD='\033[1m'

# Definição dos Repositórios e Pastas
TIMEPULSE_DIR="/opt/timepulse"
TIMEPULSE_REPO="https://github.com/luishplleite/aisisten.git"

OPTIROTA_DIR="/opt/optirota"
OPTIROTA_REPO="https://github.com/luishplleite/rota-certa.git"

echo -e "${BLUE} Iniciando Atualização do Sistema...${NC}"

# 1. ATUALIZAR TIMEPULSE AI
echo -e "\n${YELLOW}>>> Atualizando TimePulse AI ($TIMEPULSE_REPO)...${NC}"
if [ -d "$TIMEPULSE_DIR" ]; then
    cd "$TIMEPULSE_DIR"
    # Garante que a URL remota está correta
    git remote set-url origin "$TIMEPULSE_REPO"
    git pull origin main || git pull origin master
    echo -e "${GREEN}Código atualizado. Reconstruindo container...${NC}"
    docker compose up -d --build
else
    echo -e "${RED}Erro: Diretório $TIMEPULSE_DIR não encontrado.${NC}"
fi

# 2. ATUALIZAR OPTIROTA
echo -e "\n${YELLOW}>>> Atualizando OptiRota ($OPTIROTA_REPO)...${NC}"
if [ -d "$OPTIROTA_DIR" ]; then
    cd "$OPTIROTA_DIR"
    # Garante que a URL remota está correta
    git remote set-url origin "$OPTIROTA_REPO"
    git pull origin main || git pull origin master
    echo -e "${GREEN}Código atualizado. Reconstruindo container...${NC}"
    docker compose up -d --build
else
    echo -e "${RED}Erro: Diretório $OPTIROTA_DIR não encontrado.${NC}"
fi

# 3. MANUTENÇÃO DE DISCO
echo -e "\n${YELLOW}Limpando imagens Docker antigas para liberar espaço...${NC}"
docker image prune -f

echo -e "\n${GREEN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║      DEPLOY FINALIZADO COM SUCESSO!          ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
