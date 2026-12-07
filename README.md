# Rick and Morty. Найди персонажа

Учебное Flutter-приложение по разделу 15 курса «Изучаем Flutter». Оно загружает персонажей из [Rick and Morty API](https://rickandmortyapi.com/documentation), ищет по части имени, подгружает страницы при прокрутке и обновляет выдачу свайпом вниз. После перезапуска HydratedBloc восстанавливает запрос, результаты и позицию пагинации.

## Запуск на Android

Установите Flutter и Android SDK, затем запустите Android Emulator из Android Studio или командой `flutter emulators --launch <id>`. Для доступа к API эмулятору нужен интернет. Проект настроен на Dart 3.13.2 и проверяется с Flutter 3.47.2.

```sh
flutter pub get
flutter devices
flutter run -d <device-id>
```

## Генерация и проверки

Freezed генерирует неизменяемые модели, события и состояния BLoC. JSON-адаптеры моделей генерирует json_serializable. Сгенерированные файлы входят в проект.

```sh
dart run build_runner build
dart format lib test
flutter analyze
flutter test
```

`lib/data` содержит модели и HTTP-репозиторий, `lib/bloc` управляет поиском, обновлением, пагинацией и сохранением состояния, `lib/ui` содержит экран и виджеты. Pull-to-Refresh реализован встроенным Flutter RefreshIndicator.
