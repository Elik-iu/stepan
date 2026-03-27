# Используем актуальный и поддерживаемый образ Eclipse Temurin
FROM eclipse-temurin:11-jdk-alpine

# Устанавливаем рабочую директорию внутри контейнера
WORKDIR /app

# Копируем исходный код игры в контейнер
COPY game.java .

# Компилируем Java-файл
RUN javac game.java

# Указываем команду для запуска при старте контейнера
CMD ["java", "game"]