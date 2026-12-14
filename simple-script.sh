#!/bin/sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

init_language() {
    printf "Выберите язык / Select language:\n"
    printf "1. Русский\n"
    printf "2. English\n"
    printf "Ваш выбор / Your choice [1-2]: "
    read -r lang_choice
    case $lang_choice in
        1) LANG="ru" ;;
        2) LANG="en" ;;
        *) LANG="ru" ;;
    esac
}

localize() {
    key="$1"
    param="${2:-}"
    case "$LANG" in
        "en")
            case "$key" in
                "menu_title") echo " TorrServer Manager for OpenWrt" ;;
                "install") echo "1. Install TorrServer" ;;
                "uninstall") echo "2. Uninstall TorrServer" ;;
                "update") echo "3. Check for updates" ;;
                "exit") echo "4. Exit" ;;
                "choice_prompt") echo "Select action [1-4]: " ;;
                "invalid_choice") echo "Invalid choice, try again" ;;
                "install_path") echo "Enter installation path [/opt/torrserver]: " ;;
                "service_name") echo "Enter service name [torrserver]: " ;;
                "enter_ip") echo "Enter IP address [default: $param]: " ;;
                "enter_port") echo "Enter port [8090]: " ;;
                "port_range") echo "Port must be between 1-65535" ;;
                "unsupported_arch") echo "Unsupported architecture: $param" ;;
                "version_error") echo "Failed to get version" ;;
                "download_error") echo "Download error" ;;
                "dir_error") echo "Failed to create directories" ;;
                "service_error") echo "Failed to create service file" ;;
                "autostart_error") echo "Failed to add to autostart" ;;
                "start_error") echo "Failed to start service" ;;
                "install_success") echo "TorrServer successfully installed and running" ;;
                "address") echo "Address: $param" ;;
                "logs") echo "Logs: $param" ;;
                "service_removed") echo "Service $param removed" ;;
                "service_not_found") echo "Service $param not found" ;;
                "dir_removed") echo "Directory $param successfully removed" ;;
                "dir_not_found") echo "Directory $param not found" ;;
                "current_ver") echo "Current version: $param" ;;
                "available_ver") echo "Available version: $param" ;;
                "latest_ver") echo "Latest version installed" ;;
                "update_prompt") echo "Update? [y/N]: " ;;
                "update_success") echo "TorrServer successfully updated" ;;
                "update_cancel") echo "Update canceled" ;;
                "not_installed") echo "TorrServer is not installed" ;;
                "invalid_ip") echo "Invalid IP address: $param" ;;
                "return_menu") echo "1. Return to menu" ;;
                "exit_script") echo "2. Exit script" ;;
                "return_prompt") echo "Select action [1-2]: " ;;
                "downloading") echo "Downloading TorrServer ($param)..." ;;
                "creating_service") echo "Creating service file..." ;;
                "install_failed") echo "Installation failed: $param" ;;
                "stop_error") echo "Failed to stop service" ;;
                "move_error") echo "Failed to replace binary" ;;
                "version_check_error") echo "Failed to check current version" ;;
                "updated_to_version") echo "Successfully updated to version: $param" ;;
                "upx_compressed") echo "File compressed with UPX" ;;
                "upx_failed") echo "UPX compression failed, using original file" ;;
                "upx_installing") echo "Installing UPX for compression" ;;
                "upx_installed_compressed") echo "UPX installed and file compressed" ;;
                "upx_installed_failed") echo "UPX installed but compression failed" ;;
                "upx_not_available") echo "UPX not available, using original file" ;;
                "service_file_updating") echo "Service file differs from template, updating..." ;;
                "service_file_updated") echo "Service file updated and service restarted" ;;
                "service_file_ok") echo "Service file is up to date" ;;
                "download_success") echo "Downloaded successfully: $param bytes" ;;
                "download_error_404") echo "File not found on server (unsupported architecture: $param?)" ;;
                "download_error_empty") echo "Server returned an empty file" ;;
                "download_error_small") echo "Downloaded file is too small ($param bytes) — probably an error page" ;;
                "download_error_invalid") echo "Downloaded file is not a valid ELF binary (size: $param bytes)" ;;
                "download_error_generic") echo "Download failed (wget exit code: $param). See debug info above" ;;
                *) echo "$key" ;;
            esac
            ;;
        *)
            case "$key" in
                "menu_title") echo " TorrServer Manager для OpenWrt" ;;
                "install") echo "1. Установить TorrServer" ;;
                "uninstall") echo "2. Удалить TorrServer" ;;
                "update") echo "3. Проверить обновления" ;;
                "exit") echo "4. Выход" ;;
                "choice_prompt") echo "Выберите действие [1-4]: " ;;
                "invalid_choice") echo "Неверный выбор, попробуйте снова" ;;
                "install_path") echo "Введите путь установки [/opt/torrserver]: " ;;
                "service_name") echo "Введите имя сервиса [torrserver]: " ;;
                "enter_ip") echo "Введите IP-адрес [по умолчанию: $param]: " ;;
                "enter_port") echo "Введите порт [8090]: " ;;
                "port_range") echo "Порт должен быть числом 1-65535" ;;
                "unsupported_arch") echo "Неподдерживаемая архитектура: $param" ;;
                "version_error") echo "Не удалось получить версию" ;;
                "download_error") echo "Ошибка загрузки" ;;
                "dir_error") echo "Не удалось создать директории" ;;
                "service_error") echo "Ошибка создания service-файла" ;;
                "autostart_error") echo "Ошибка добавления в автозагрузку" ;;
                "start_error") echo "Ошибка запуска сервиса" ;;
                "install_success") echo "TorrServer успешно установлен и запущен" ;;
                "address") echo "Адрес: $param" ;;
                "logs") echo "Логи: $param" ;;
                "service_removed") echo "Сервис $param удален" ;;
                "service_not_found") echo "Сервис $param не найден" ;;
                "dir_removed") echo "Директория $param успешно удалена" ;;
                "dir_not_found") echo "Директория $param не найдена" ;;
                "current_ver") echo "Текущая версия: $param" ;;
                "available_ver") echo "Доступная версия: $param" ;;
                "latest_ver") echo "Установлена актуальная версия" ;;
                "update_prompt") echo "Обновить? [y/N]: " ;;
                "update_success") echo "TorrServer успешно обновлён" ;;
                "update_cancel") echo "Обновление отменено" ;;
                "not_installed") echo "TorrServer не установлен" ;;
                "invalid_ip") echo "Некорректный IP-адрес: $param" ;;
                "return_menu") echo "1. Вернуться в меню" ;;
                "exit_script") echo "2. Завершить работу скрипта" ;;
                "return_prompt") echo "Выберите действие [1-2]: " ;;
                "downloading") echo "Загрузка TorrServer ($param)..." ;;
                "creating_service") echo "Создание service-файла..." ;;
                "install_failed") echo "Ошибка установки: $param" ;;
                "stop_error") echo "Не удалось остановить сервис" ;;
                "move_error") echo "Не удалось заменить бинарный файл" ;;
                "version_check_error") echo "Ошибка проверки текущей версии" ;;
                "updated_to_version") echo "Успешно обновлено до версии: $param" ;;
                "upx_compressed") echo "Файл успешно сжат с помощью UPX" ;;
                "upx_failed") echo "Ошибка сжатия UPX, используется оригинальный файл" ;;
                "upx_installing") echo "Установка UPX для сжатия бинарника..." ;;
                "upx_installed_compressed") echo "UPX установлен и файл успешно сжат" ;;
                "upx_installed_failed") echo "UPX установлен, но сжатие не удалось" ;;
                "upx_not_available") echo "UPX недоступен, используется оригинальный файл" ;;
                "service_file_updating") echo "Service-файл отличается от шаблона, обновление..." ;;
                "service_file_updated") echo "Service-файл обновлён, сервис перезапущен" ;;
                "service_file_ok") echo "Service-файл актуален" ;;
                "download_success") echo "Успешно загружено: $param байт" ;;
                "download_error_404") echo "Файл не найден на сервере (неподдерживаемая архитектура: $param?)" ;;
                "download_error_empty") echo "Сервер вернул пустой файл" ;;
                "download_error_small") echo "Файл слишком мал ($param байт) — вероятно, это страница ошибки" ;;
                "download_error_invalid") echo "Загруженный файл не является бинарником ELF (размер: $param байт)" ;;
                "download_error_generic") echo "Ошибка загрузки (код возврата wget: $param). Диагностика выше" ;;
                *) echo "$key" ;;
            esac
            ;;
    esac
}

error() {
    local msg
    if [ $# -gt 1 ]; then msg=$(localize "$1" "$2"); else msg=$(localize "$1" ""); fi
    printf "${RED:-}[ERROR] %s${NC:-}\n" "$msg" >&2
    exit 1
}

info() {
    local msg
    if [ $# -gt 1 ]; then msg=$(localize "$1" "$2"); else msg=$(localize "$1" ""); fi
    printf "%s\n" "$msg"
}

success() {
    local msg
    if [ $# -gt 1 ]; then msg=$(localize "$1" "$2"); else msg=$(localize "$1" ""); fi
    printf "${GREEN:-}%s${NC:-}\n" "$msg"
}

get_default_lan_ip() {
    local lan_ip
    lan_ip=$(uci -q get network.lan.ipaddr | tr -d '[:space:]')
    lan_ip="${lan_ip%%/*}"

    if [ -z "$lan_ip" ]; then
        lan_ip=$(ifconfig br-lan 2>/dev/null | awk '/inet addr/{print substr($2,6)}')
    fi
    if [ -z "$lan_ip" ]; then
        lan_ip=$(ip -4 addr show br-lan 2>/dev/null | awk '/inet /{print $2}' | cut -d/ -f1 | head -n1)
    fi

    echo "${lan_ip:-192.168.1.1}"
}

get_architecture() {
    case $(uname -m) in
        x86_64|amd64) printf "amd64\n" ;;
        i[3456]86|x86) printf "386\n" ;;
        aarch64|arm64) printf "arm64\n" ;;
        armv7*|arm-7|armhf) printf "arm7\n" ;;
        armv[56]*|arm-[56]) printf "arm5\n" ;;
        mips) printf "mips\n" ;;
        mips64) printf "mips64\n" ;;
        mips64el) printf "mips64le\n" ;;
        mipsel) printf "mipsle\n" ;;
        *) error "unsupported_arch" "$(uname -m)" ;;
    esac
}

validate_ip() {
    ip="$1"
    if printf "%s" "$ip" | grep -Eq '^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?).){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$'; then
        return 0
    fi
    if printf "%s" "$ip" | grep -Eq '^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|::([0-9a-fA-F]{1,4}:){0,6}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4})$'; then
        return 0
    fi
    return 1
}

get_latest_version() {
    local tmp_file=$(mktemp)
    wget -q -O "$tmp_file" "https://api.github.com/repos/YouROK/TorrServer/releases/latest"
    local latest=$(sed -nE 's/.*"tag_name":[[:space:]]*"([^"]+)".*/\1/p' "$tmp_file")
    rm -f "$tmp_file"
    [ -z "$latest" ] && error "version_error"
    printf "%s\n" "$latest"
}

get_current_version() {
    [ -f "$INSTALL_DIR/$SERVICE_NAME" ] || return 1
    ver=$("$INSTALL_DIR/$SERVICE_NAME" --version 2>&1 | tail -n 1 | sed -n 's/.*TorrServer \([^ ]*\).*/\1/p')
    [ -z "$ver" ] && return 1
    printf "%s\n" "$ver"
}

create_dirs() {
    LOG_DIR="$INSTALL_DIR/log"
    CONF_DIR="$INSTALL_DIR/conf"
    mkdir -p "$INSTALL_DIR" "$LOG_DIR" "$CONF_DIR" || error "dir_error"
    chmod 700 "$INSTALL_DIR" "$LOG_DIR" "$CONF_DIR"
}

download_torrserver() {
    original_url="https://github.com/YouROK/TorrServer/releases/latest/download/TorrServer-linux-$ARCH"
    info "downloading" "$ARCH"
    printf "  URL (direct): %s\n" "$original_url"

    temp_file="${INSTALL_DIR}/torrserver.tmp.$$"

    mirrors="
        https://gh-proxy.com/
        https://ghfast.top/
        https://ghproxy.net/
        https://github.akams.cn/
    "

    download_ok=0

    # 1. Пробуем зеркала
    for mirror in $mirrors; do
        url="${mirror}${original_url}"
        printf "  Trying mirror: %s\n" "$url"

        wget_rc=0
        wget -T 30 -O "$temp_file" "$url" || wget_rc=$?

        if [ "$wget_rc" -eq 0 ] && [ -s "$temp_file" ]; then
            file_size=$(wc -c < "$temp_file" | tr -d ' ')
            if [ "$file_size" -gt 1000000 ] && ! head -c 500 "$temp_file" | grep -qiE 'html|not found|404|<!doctype'; then
                download_ok=1
                break
            fi
        fi
        [ -f "$temp_file" ] && rm -f "$temp_file"
    done

    # 2. Если все зеркала не сработали, пробуем прямой GitHub
    if [ "$download_ok" -eq 0 ]; then
        printf "  All mirrors failed, trying direct GitHub...\n"
        url="$original_url"
        wget_rc=0
        wget -T 30 -O "$temp_file" "$url" || wget_rc=$?

        if [ "$wget_rc" -eq 0 ] && [ -s "$temp_file" ]; then
            file_size=$(wc -c < "$temp_file" | tr -d ' ')
            if [ "$file_size" -gt 1000000 ] && ! head -c 500 "$temp_file" | grep -qiE 'html|not found|404|<!doctype'; then
                download_ok=1
            fi
        fi
    fi

    if [ "$download_ok" -eq 0 ]; then
        [ -f "$temp_file" ] && rm -f "$temp_file"
        printf "${YELLOW:-}[DEBUG] URL: %s${NC:-}\n" "$original_url" >&2
        error "download_error_generic" "All mirrors and direct download failed"
        return 1
    fi

    file_size=$(wc -c < "$temp_file" 2>/dev/null | tr -d ' ')
    info "download_success" "$file_size"

    # --- ELF-магия: первые 4 байта должны быть 0x7F 'E' 'L' 'F' ---
    # busybox на OpenWrt обычно НЕ имеет od, зато имеет hexdump.
    magic=""
    if command -v od >/dev/null 2>&1; then
        magic=$(dd if="$temp_file" bs=1 count=4 2>/dev/null | od -An -tx1 | tr -d ' \n')
    elif command -v hexdump >/dev/null 2>&1; then
        magic=$(dd if="$temp_file" bs=1 count=4 2>/dev/null | hexdump -v -e '/1 "%02x"')
    elif command -v xxd >/dev/null 2>&1; then
        magic=$(dd if="$temp_file" bs=1 count=4 2>/dev/null | xxd -p)
    else
        printf "${YELLOW:-}[DEBUG] Нет ни od, ни hexdump, ни xxd — пропускаем ELF-проверку${NC:-}\n" >&2
        magic="7f454c46"
    fi

    if [ "$magic" != "7f454c46" ]; then
        rm -f "$temp_file"
        printf "${YELLOW:-}[DEBUG] URL: %s${NC:-}\n" "$url" >&2
        printf "${YELLOW:-}[DEBUG] Первые байты файла: %s (ожидалось 7f454c46 = ELF)${NC:-}\n" "$magic" >&2
        error "download_error_invalid" "$file_size"
        return 1
    fi

    if [ -f "/etc/init.d/$SERVICE_NAME" ]; then
        if ! "/etc/init.d/$SERVICE_NAME" stop >/dev/null 2>&1; then
            rm -f "$temp_file"
            error "stop_error" ""
            return 1
        fi
        sleep 1
    fi

    chmod +x "$temp_file"

    if command -v upx >/dev/null 2>&1; then
        if upx --lzma --best "$temp_file" >/dev/null 2>&1; then
            info "upx_compressed" ""
        else
            info "upx_failed" ""
        fi
    else
        info "upx_installing" ""
        if opkg update >/dev/null 2>&1 && opkg install upx >/dev/null 2>&1; then
            if upx --lzma --best "$temp_file" >/dev/null 2>&1; then
                info "upx_installed_compressed" ""
            else
                info "upx_installed_failed" ""
            fi
        else
            info "upx_not_available" ""
        fi
    fi

    if ! mv -f "$temp_file" "${INSTALL_DIR}/${SERVICE_NAME}"; then
        rm -f "$temp_file"
        error "move_error" ""
        return 1
    fi
    return 0
}

# Генерирует содержимое service-файла в stdout по актуальному шаблону.
# Требует глобально заданных: INSTALL_DIR, SERVICE_NAME, CONF_DIR, LOG_FILE, IP, PORT, IP_PARAM
render_service_file() {
    printf '#!/bin/sh /etc/rc.common
START=99
USE_PROCD=1

APP="%s"
CONF_DIR="%s"
LOG_FILE="%s"
IP="%s"
PORT="%s"
IP_PARAM="%s"
SERVICE_NAME="%s"

start_service() {
    procd_open_instance
    procd_set_param command "$APP" $IP_PARAM "$IP" -p "$PORT" -d "$CONF_DIR" -l "$LOG_FILE"
    procd_set_param respawn
    procd_set_param respawn_retry 5
    procd_set_param stdout 1
    procd_set_param stderr 1
    procd_set_param pidfile /var/run/$SERVICE_NAME.pid
    procd_close_instance
}

reload_service() {
    procd_send_signal "$SERVICE_NAME" 1 >/dev/null 2>&1 || {
        /etc/init.d/$SERVICE_NAME restart >/dev/null 2>&1
    }
}

stop_service() {
    procd_kill "$SERVICE_NAME" 9 >/dev/null 2>&1
}
' "$INSTALL_DIR/$SERVICE_NAME" "$CONF_DIR" "$LOG_FILE" "$IP" "$PORT" "$IP_PARAM" "$SERVICE_NAME"
}

create_service_file() {
    info "creating_service"
    render_service_file > "/etc/init.d/$SERVICE_NAME" || error "service_error"
    chmod +x "/etc/init.d/$SERVICE_NAME"
}

# Возвращает 0, если текущий service-файл отличается от шаблона, и 1 — если совпадает.
service_file_differs() {
    local existing="/etc/init.d/$SERVICE_NAME"
    [ -f "$existing" ] || return 0
    local tmp="$(mktemp)"
    render_service_file > "$tmp" || { rm -f "$tmp"; return 0; }
    if cmp -s "$tmp" "$existing"; then
        rm -f "$tmp"
        return 1
    fi
    rm -f "$tmp"
    return 0
}

# Извлекает текущие настройки из service-файла.
# Возвращает 1, если файл отсутствует или IP не найден (тогда sync не выполняется).
read_service_settings_from_file() {
    local f="/etc/init.d/$SERVICE_NAME"
    [ -f "$f" ] || return 1
    IP=$(sed -n 's/^IP="\(.*\)"$/\1/p' "$f" | head -n1)
    PORT=$(sed -n 's/^PORT="\(.*\)"$/\1/p' "$f" | head -n1)
    IP_PARAM=$(sed -n 's/^IP_PARAM="\(.*\)"$/\1/p' "$f" | head -n1)
    CONF_DIR=$(sed -n 's/^CONF_DIR="\(.*\)"$/\1/p' "$f" | head -n1)
    LOG_FILE=$(sed -n 's/^LOG_FILE="\(.*\)"$/\1/p' "$f" | head -n1)
    [ -n "$IP" ] || return 1
    [ -z "$PORT" ] && PORT="8090"
    [ -z "$IP_PARAM" ] && { [ "$IP" = "${IP#*:}" ] && IP_PARAM="-4" || IP_PARAM="-6"; }
    [ -z "$CONF_DIR" ] && CONF_DIR="$INSTALL_DIR/conf"
    [ -z "$LOG_FILE" ] && LOG_FILE="$INSTALL_DIR/log/error.log"
    return 0
}

# Принудительное обновление service-файла, если он отличается от шаблона.
# Возвращает 0 если файл был обновлён, 1 если уже актуален.
sync_service_file() {
    if service_file_differs; then
        info "service_file_updating"
        create_service_file
        /etc/init.d/"$SERVICE_NAME" enable >/dev/null 2>&1 || true
        /etc/init.d/"$SERVICE_NAME" restart >/dev/null 2>&1 || \
            /etc/init.d/"$SERVICE_NAME" start >/dev/null 2>&1 || true
        success "service_file_updated"
        return 0
    fi
    return 1
}

path_settings() {
    printf "%s" "$(localize "install_path")"
    read -r INSTALL_DIR
    INSTALL_DIR=${INSTALL_DIR:-/opt/torrserver}
    printf "%s" "$(localize "service_name")"
    read -r SERVICE_NAME
    SERVICE_NAME=${SERVICE_NAME:-torrserver}
}

server_settings() {
    DEFAULT_IP=$(get_default_lan_ip)
    while :; do
        printf "%s" "$(localize "enter_ip" "$DEFAULT_IP")"
        read -r IP
        IP="${IP:-$DEFAULT_IP}"
        if validate_ip "$IP"; then break; fi
        info "invalid_ip" "$IP"
    done
    [ "$IP" = "${IP#*:}" ] && IP_PARAM="-4" || IP_PARAM="-6"

    while :; do
        printf "%s" "$(localize "enter_port")"
        read -r PORT
        PORT="${PORT:-8090}"
        if printf "%s" "$PORT" | grep -qE '^[0-9]+$' && [ "$PORT" -gt 0 ] && [ "$PORT" -lt 65536 ]; then
            break
        fi
        info "port_range" ""
    done
}

install_torrserver() {
    server_settings
    create_dirs
    if ! download_torrserver; then error "install_failed" "Download failed"; fi
    if ! create_service_file; then error "install_failed" "Service creation failed"; fi
    if ! /etc/init.d/"$SERVICE_NAME" enable; then error "autostart_error" ""; fi
    # restart || start — чтобы при повторной установке новые IP/PORT применились
    if ! { /etc/init.d/"$SERVICE_NAME" restart >/dev/null 2>&1 || /etc/init.d/"$SERVICE_NAME" start; }; then
        error "start_error" ""
    fi
    success "install_success" ""
    info "address" "http://${IP}:${PORT}"
    info "logs" "${LOG_DIR}/error.log"
}

uninstall_torrserver() {
    if [ -f "/etc/init.d/$SERVICE_NAME" ]; then
        "/etc/init.d/$SERVICE_NAME" stop >/dev/null 2>&1 || true
        "/etc/init.d/$SERVICE_NAME" disable >/dev/null 2>&1 || true
        rm -f "/etc/init.d/$SERVICE_NAME"
        info "service_removed" "$SERVICE_NAME"
    else
        info "service_not_found" "$SERVICE_NAME"
    fi
    if [ -d "$INSTALL_DIR" ]; then
        rm -rf "$INSTALL_DIR"
        success "dir_removed" "$INSTALL_DIR"
    else
        info "dir_not_found" "$INSTALL_DIR"
    fi
}

check_updates() {
    if [ ! -f "$INSTALL_DIR/$SERVICE_NAME" ]; then
        error "not_installed" ""
        return 1
    fi

    # 1) Принудительно синхронизируем service-файл с шаблоном.
    #    Если извлечь IP из старого файла не удалось — просто пропускаем,
    #    чтобы не затирать пользовательские настройки вслепую.
    if read_service_settings_from_file; then
        if ! sync_service_file; then
            info "service_file_ok" ""
        fi
    fi

    # 2) Проверка версии бинарника.
    local current=$(get_current_version)
    if [ -z "$current" ]; then
        error "version_check_error" ""
        return 1
    fi

    local latest=$(get_latest_version)
    info "current_ver" "$current"
    info "available_ver" "$latest"

    if [ "$current" = "$latest" ]; then
        success "latest_ver" ""
        return 0
    fi

    printf "%s" "$(localize "update_prompt")"
    read -r answer
    case "$answer" in
        [yY]*)
            if download_torrserver; then
                "/etc/init.d/$SERVICE_NAME" restart >/dev/null 2>&1 || \
                    "/etc/init.d/$SERVICE_NAME" start >/dev/null 2>&1 || true
                success "update_success" ""
                new_ver=$(get_current_version)
                [ -n "$new_ver" ] && info "updated_to_version" "$new_ver"
            fi
            ;;
        *)
            info "update_cancel" ""
            ;;
    esac
}

show_menu() {
    clear
    printf "\n%s\n" "===================================="
    printf "%s\n" "$(localize "menu_title")"
    printf "%s\n" "===================================="
    printf "\n%s\n" "$(localize "install")"
    printf "%s\n" "$(localize "uninstall")"
    printf "%s\n" "$(localize "update")"
    printf "%s\n\n" "$(localize "exit")"
}

confirm_return() {
    printf "\n%s\n" "------------------------------------"
    printf "%s\n" "$(localize "return_menu")"
    printf "%s\n" "$(localize "exit_script")"
    printf "%s\n" "------------------------------------"
    while :; do
        printf "%s" "$(localize "return_prompt")"
        read -r return_choice
        case "$return_choice" in
            1) return 0 ;;
            2) exit 0 ;;
            *) printf "%s\n" "$(localize "invalid_choice")" ;;
        esac
    done
}

set -e
init_language
ARCH=$(get_architecture)

while :; do
    show_menu
    while :; do
        printf "%s" "$(localize "choice_prompt")"
        read -r choice
        case "$choice" in
            1) path_settings; install_torrserver; confirm_return; break ;;
            2) path_settings; uninstall_torrserver; confirm_return; break ;;
            3) path_settings; check_updates; confirm_return; break ;;
            4) exit 0 ;;
            *) printf "%s\n" "$(localize "invalid_choice")" ;;
        esac
    done
done
