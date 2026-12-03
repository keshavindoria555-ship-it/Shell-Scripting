#!/bin/bash
install_package() {
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update && sudo apt-get install -y nginx
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y nginx
    else
        echo "Unsupported package manager. Install nginx manually."
        return 1
    fi
}
configure_service() {
    echo "Nginx configuration location: /etc/nginx/nginx.conf"
    echo "Review/edit that file with your preferred editor."
    sudo nginx -t
}
start_service() {
    sudo systemctl enable --now nginx
    sudo systemctl status nginx --no-pager
}
read -rp "Install nginx now? (y/n): " answer
if [[ "$answer" == [yY] ]]; then
    install_package && configure_service && start_service
else
    echo "No changes made."
fi
