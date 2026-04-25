# Quiz Yaroslav — Flutter Quiz App

Приложение для прохождения теста по Dart и Flutter, реализованное с использованием архитектуры MVVM.

## Описание

Приложение предлагает пройти тест из 12 вопросов, разделённых по темам:
- **Dart основы** — фундаментальные концепции языка Dart
- **Widgets** — виджеты Flutter и их особенности
- **Структура проекта** — pubspec.yaml, assets, пакеты
- **Архитектура** — Navigator, ChangeNotifier, HTTP

По завершении теста отображается результат: количество правильных ответов, процент и текстовая интерпретация.

## Архитектура (MVVM)

```
lib/
├── main.dart                       # Точка входа, роутинг
├── models/
│   └── question.dart               # Модель вопроса
├── data/
│   └── question_repository.dart    # Загрузка JSON из assets
├── viewmodels/
│   └── quiz_viewmodel.dart         # Бизнес-логика (ChangeNotifier)
└── ui/
    ├── home_screen.dart            # Главный экран
    ├── quiz_screen.dart            # Экран тестирования
    ├── result_screen.dart          # Экран результата
    └── widgets/
        ├── option_button.dart      # Кнопка варианта ответа
        └── primary_button.dart     # Основная кнопка
```

## Запуск

```bash
# Установка зависимостей
flutter pub get

# Запуск на подключённом устройстве или эмуляторе
flutter run

# Анализ кода
flutter analyze
```

## Требования

- Flutter SDK >= 3.9.2
- Android SDK (для запуска на Android)

## Скриншоты

*(см. папку `screenshots/`)*
