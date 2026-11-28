# Mood App — Смена настроения

Приложение показывает случайное настроение с картинкой и подписью.
При нажатии кнопки выбирается новое настроение из списка.

## Автор

<Колесников Влад>, группа <ИСП-241>, дата сдачи <28.11.2026>

## Стек

- Flutter
- Dart
- Платформа: Web (Chrome)
- IDE: VS Code

## Скриншот

![Скриншот](img/step2_Колесников.png)

## Структура проекта

- `lib/main.dart` — точка входа, MaterialApp
- `lib/mood_page.dart` — StatefulWidget, хранит индекс настроения и меняет его через setState
- `lib/mood_card.dart` — StatelessWidget карточки настроения, данные передаются через конструктор
- `lib/gradient_background.dart` — StatelessWidget с LinearGradient фоном
- `assets/images/` — картинки настроений

## Как запустить

```bash
git clone <https://github.com/Demor865/Flutter_Lab6.git>
cd mood_app_fio
flutter pub get
flutter run -d chrome
```
