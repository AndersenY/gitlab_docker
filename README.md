Для запуска:

./scripts/generate-certs.sh

sudo docker compose up

Доступен через:
https://localhost:8443

При первом входе:

Логин: root
Пароль: sudo docker exec -it gitlab grep 'Password:' /etc/gitlab/initial_root_password
