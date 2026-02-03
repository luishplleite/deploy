#!/bin/bash

# ==========================================================================
# OptiRota & TimePulse AI - SCRIPT DE DEPLOY AUTOMÁTICO
# Versão: 1.2 - Anti-Conflito (Santos/SP)
# ==========================================================================

set -e

# Cores para saída
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

TIMEPULSE_DIR="/opt/timepulse"
OPTIROTA_DIR="/opt/optirota"

echo -e "${BLUE} Iniciando Atualização do Sistema...${NC}"

# Função para atualizar repositório sem travar em conflitos
update_repo() {
    local dir=$1
    local repo=$2
    local name=$3

    echo -e "\n${YELLOW}>>> Atualizando $name...${NC}"
    if [ -d "$dir" ]; then
        cd "$dir"
        git fetch origin
        # Força o reset para o estado do GitHub (apaga mudanças locais conflitantes)
        git reset --hard origin/main || git reset --hard origin/master
        echo -e "${GREEN}$name atualizado com sucesso.${NC}"
        docker compose up -d --build
    else
        echo -e "${RED}Erro: Diretório $dir não encontrado.${NC}"
    fi
}

# 1. Executar para TimePulse
update_repo "$TIMEPULSE_DIR" "https://github.com/luishplleite/aisisten.git" "TimePulse AI"

# 2. Executar para OptiRota
update_repo "$OPTIROTA_DIR" "https://github.com/luishplleite/rota-certa.git" "OptiRota"

# 3. MANUTENÇÃO DE DISCO
echo -e "\n${YELLOW}Limpando imagens Docker antigas...${NC}"
docker image prune -f

echo -e "\n${GREEN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║      DEPLOY FINALIZADO COM SUCESSO!          ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
