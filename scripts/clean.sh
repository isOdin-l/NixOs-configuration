#!/run/current-system/sw/bin/zsh

set -e

# Цвета для вывода
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Функция вывода справки
usage() {
    cat <<EOF
Использование: $0 [опции]

Очистка системы. По умолчанию без опций показывает эту справку.

Опции:
  -a, --all          Выполнить все операции очистки
  -n, --nix          Очистка Nix (garbage collection + оптимизация)
  -l, --logs         Очистка системных логов (journalctl, оставить 3 дня)
  -c, --cache        Очистка пользовательского кэша (~/.cache/*)
  -d, --docker       Очистка Docker (system prune)
  -g, --go           Очистка кэша Go (go clean)
  -t, --tmp          Очистка временных файлов (/tmp/*)
  -r, --trash        Очистка корзины (trash-empty)
  -p, --pip          Очистка кэша pip (pip cache purge)
  -m, --npm          Очистка кэша npm (npm cache clean --force)
  -y, --yarn         Очистка кэша yarn (yarn cache clean)
  -f, --flatpak      Очистка flatpak (удаление неиспользуемых и repair)
  -h, --help         Показать эту справку
  --yes              Автоматически подтверждать действия (для sudo)

Пример:
  $0 -n -c -d      # очистить Nix, кэш и Docker
  $0 -a            # всё сразу
EOF
    exit 0
}

# Функции для каждой операции
clean_nix() {
    echo -e "${GREEN}[Nix garbage]${NC}"
    sudo nix-collect-garbage -d
    echo -e "${GREEN}Optimizing Nix store...${NC}"
    sudo nix-store --optimise
}

clean_logs() {
    echo -e "${GREEN}[System logs]${NC}"
    sudo journalctl --vacuum-time=3d
}

clean_cache() {
    echo -e "${GREEN}[User cache]${NC}"
    rm -rf ~/.cache/*
}

clean_docker() {
    echo -e "${GREEN}[Docker cache]${NC}"
    if command -v docker &> /dev/null; then
        sudo docker system prune -af
    else
        echo -e "${YELLOW}Docker not installed, skipping${NC}"
    fi
}

clean_go() {
    echo -e "${GREEN}[Go cache]${NC}"
    if [ -d ~/go/pkg ]; then
        go clean -modcache -cache
    else
        echo -e "${YELLOW}Go directory not found, skipping${NC}"
    fi
}

clean_tmp() {
    echo -e "${GREEN}[Tmp files]${NC}"
    sudo rm -rf /tmp/*
}

clean_trash() {
    echo -e "${GREEN}[Trash]${NC}"
    if command -v trash-empty &> /dev/null; then
        sudo trash-empty -f
    else
        echo -e "${YELLOW}trash-empty not installed, skipping${NC}"
    fi
}

clean_pip() {
    echo -e "${GREEN}[Pip cache]${NC}"
    if command -v pip &> /dev/null; then
        pip cache purge
    elif command -v pip3 &> /dev/null; then
        pip3 cache purge
    else
        echo -e "${YELLOW}pip not installed, skipping${NC}"
    fi
}

clean_npm() {
    echo -e "${GREEN}[NPM cache]${NC}"
    if command -v npm &> /dev/null; then
        npm cache clean
    else
        echo -e "${YELLOW}npm not installed, skipping${NC}"
    fi
}

clean_yarn() {
    echo -e "${GREEN}[Yarn cache]${NC}"
    if command -v yarn &> /dev/null; then
        yarn cache clean
    else
        echo -e "${YELLOW}yarn not installed, skipping${NC}"
    fi
}

clean_flatpak() {
    echo -e "${GREEN}[Flatpak]${NC}"
    if command -v flatpak &> /dev/null; then
        flatpak uninstall --unused -y || true
        flatpak repair -y || true
    else
        echo -e "${YELLOW}flatpak not installed, skipping${NC}"
    fi
}

# Инициализация переменных (по умолчанию все выключены)
DO_ALL=false
DO_NIX=false
DO_LOGS=false
DO_CACHE=false
DO_DOCKER=false
DO_GO=false
DO_TMP=false
DO_TRASH=false
DO_PIP=false
DO_NPM=false
DO_YARN=false
DO_FLATPAK=false
AUTO_YES=false

# Разбор аргументов
if [ $# -eq 0 ]; then
    usage
fi

while [[ $# -gt 0 ]]; do
    case "$1" in
        -a|--all) DO_ALL=true ;;
        -n|--nix) DO_NIX=true ;;
        -l|--logs) DO_LOGS=true ;;
        -c|--cache) DO_CACHE=true ;;
        -d|--docker) DO_DOCKER=true ;;
        -g|--go) DO_GO=true ;;
        -t|--tmp) DO_TMP=true ;;
        -r|--trash) DO_TRASH=true ;;
        -p|--pip) DO_PIP=true ;;
        -m|--npm) DO_NPM=true ;;
        -y|--yarn) DO_YARN=true ;;
        -f|--flatpak) DO_FLATPAK=true ;;
        --yes) AUTO_YES=true ;;
        -h|--help) usage ;;
        *) echo -e "${RED}Неизвестная опция: $1${NC}"; usage ;;
    esac
    shift
done

# Если выбрано --all, включаем всё
if [ "$DO_ALL" = true ]; then
    DO_NIX=true
    DO_LOGS=true
    DO_CACHE=true
    DO_DOCKER=true
    DO_GO=true
    DO_TMP=true
    DO_TRASH=true
    DO_PIP=true
    DO_NPM=true
    DO_YARN=true
    DO_FLATPAK=true
fi

# Проверка, что хоть что-то выбрано
if [ "$DO_NIX" = false ] && [ "$DO_LOGS" = false ] && [ "$DO_CACHE" = false ] && \
   [ "$DO_DOCKER" = false ] && [ "$DO_GO" = false ] && [ "$DO_TMP" = false ] && \
   [ "$DO_TRASH" = false ] && [ "$DO_PIP" = false ] && [ "$DO_NPM" = false ] && \
   [ "$DO_YARN" = false ] && [ "$DO_FLATPAK" = false ]; then
    echo -e "${RED}Ни одна операция не выбрана. Используйте -a или отдельные флаги.${NC}"
    usage
fi

# Запуск выбранных операций
echo -e "${GREEN}[Starting cleanup]${NC}\n"

if [ "$DO_NIX" = true ]; then clean_nix; fi
if [ "$DO_LOGS" = true ]; then clean_logs; fi
if [ "$DO_CACHE" = true ]; then clean_cache; fi
if [ "$DO_DOCKER" = true ]; then clean_docker; fi
if [ "$DO_GO" = true ]; then clean_go; fi
if [ "$DO_TMP" = true ]; then clean_tmp; fi
if [ "$DO_TRASH" = true ]; then clean_trash; fi
if [ "$DO_PIP" = true ]; then clean_pip; fi
if [ "$DO_NPM" = true ]; then clean_npm; fi
if [ "$DO_YARN" = true ]; then clean_yarn; fi
if [ "$DO_FLATPAK" = true ]; then clean_flatpak; fi

echo -e "\n${GREEN}[Cleanup completed]${NC}"
