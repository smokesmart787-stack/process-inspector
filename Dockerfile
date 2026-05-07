FROM ubuntu:22.04

# Установка необходимых инструментов
RUN apt-get update && apt-get install -y \
    dpkg-dev \
    debhelper \
    python3 \
    make \
    && rm -rf /var/lib/apt/lists/*

# Рабочая директория
WORKDIR /build

# Копируем исходники
COPY src/ ./src/
COPY debian/ ./debian/

# Создаём скрипт сборки
RUN echo '#!/bin/bash\n\
set -e\n\
echo "=== Начинаем сборку .deb пакета ==="\n\
\n\
# Создаём структуру\n\
mkdir -p process-inspector_1.0.0/DEBIAN\n\
mkdir -p process-inspector_1.0.0/usr/local/bin\n\
\n\
# Копируем файлы\n\
cp debian/control process-inspector_1.0.0/DEBIAN/\n\
cp src/process_inspector.py process-inspector_1.0.0/usr/local/bin/process-inspector\n\
\n\
# Устанавливаем права\n\
chmod 755 process-inspector_1.0.0/usr/local/bin/process-inspector\n\
\n\
# Собираем пакет\n\
dpkg-deb --build process-inspector_1.0.0\n\
\n\
# Копируем результат\n\
mkdir -p /output\n\
cp *.deb /output/\n\
\n\
echo "=== Сборка завершена ==="\n\
ls -la *.deb\n\
' > /build/build.sh && chmod +x /build/build.sh

CMD ["/build/build.sh"]
