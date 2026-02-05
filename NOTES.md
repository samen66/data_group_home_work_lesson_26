# Конспект: Анимации во Flutter

## 1. Staggered-анимации (Последовательные эффекты через Interval)

### Что это такое?
**Staggered-анимация** — это техника, при которой несколько анимаций запускаются с разными задержками, создавая эффект "волны" или последовательного появления элементов. Все анимации управляются **одним AnimationController**, но каждая занимает только часть общего времени благодаря `Interval`.

### Как работает Interval?
```dart
// Interval(start, end) - где start и end от 0.0 до 1.0
// Это часть общего времени анимации

// Пример: элемент появляется с 0% до 25% общего времени
_opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
  CurvedAnimation(
    parent: _controller, // общий контроллер
    curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
  ),
);
```

### Когда применять?
- Появление элементов на экране (splash, onboarding)
- Анимация списков с последовательным появлением карточек
- Сложные UI-эффекты (кнопки, формы)
- Загрузочные экраны с поэтапным появлением контента

### ⚠️ Типичные ошибки и подводные камни

1. **Неправильные интервалы Interval**
   - Если `start >= end`, анимация не сработает
   - Если интервалы не перекрываются, появятся "паузы" между анимациями
   - Решение: планируйте интервалы заранее, используйте перекрытия (overlap)

2. **Забыть вызвать `dispose()` для AnimationController**
   - Приводит к утечкам памяти
   - Решение: всегда вызывайте `_controller.dispose()` в `dispose()` виджета

---

## 2. Hero-анимации между экранами

### Что это такое?
**Hero-анимация** — это плавный переход элемента между двумя экранами, где элемент "летит" от одной позиции к другой. Flutter автоматически анимирует размер, позицию и форму виджета.

### Как использовать?
```dart
// На первом экране
Hero(
  tag: 'unique-hero-tag', // должен быть уникальным!
  child: Image.asset('photo.jpg'),
)

// На втором экране (тот же tag!)
Hero(
  tag: 'unique-hero-tag',
  child: Image.asset('photo.jpg'),
)
```

### Когда применять?
- Переход от списка к детальному экрану (галерея, каталог)
- Анимация аватаров при переходе в профиль
- Переход карточек товаров к странице товара
- Любой случай, когда один элемент "переезжает" на другой экран

### ⚠️ Типичные ошибки и подводные камни

1. **Неуникальные или несовпадающие теги (tag)**
   - Hero не найдёт пару и анимация не сработает
   - Решение: используйте уникальные идентификаторы (например, ID элемента)
   ```dart
   tag: 'hero-image-${item.id}' // уникальный тег для каждого элемента
   ```

2. **Hero с Material виджетами (Text, Icon)**
   - Могут возникать ошибки overflow во время анимации
   - Решение: оберните в `Material(color: Colors.transparent, child: ...)`
   ```dart
   Hero(
     tag: 'title',
     child: Material(
       color: Colors.transparent,
       child: Text('Title'),
     ),
   )
   ```

---

## 3. AnimatedList: Анимации списков

### Что это такое?
**AnimatedList** — это виджет, который автоматически анимирует добавление и удаление элементов списка. В отличие от обычного ListView, он отслеживает изменения и создаёт плавные переходы.

### Как использовать?
```dart
// Создаём ключ для доступа к состоянию
final GlobalKey<AnimatedListState> _listKey = GlobalKey();

// Добавление элемента с анимацией
_listKey.currentState?.insertItem(
  index,
  duration: const Duration(milliseconds: 400),
);

// Удаление элемента с анимацией
_listKey.currentState?.removeItem(
  index,
  (context, animation) => _buildItem(item, animation),
  duration: const Duration(milliseconds: 400),
);
```

### Когда применять?
- Списки задач (todo list)
- Чаты (появление новых сообщений)
- Корзина покупок (добавление/удаление товаров)
- Любые списки с динамическим контентом

### ⚠️ Типичные ошибки и подводные камни

1. **Рассинхронизация данных и виджета**
   - `insertItem`/`removeItem` только анимируют, но НЕ изменяют ваш список данных
   - Решение: СНАЧАЛА измените данные, ПОТОМ вызовите метод анимации
   ```dart
   _items.add(newItem);           // 1. Изменили данные
   _listKey.currentState?.insertItem(index); // 2. Запустили анимацию
   ```

2. **Неправильный itemBuilder при удалении**
   - При удалении нужно передать builder в `removeItem`, который использует УДАЛЁННЫЙ элемент
   - Решение: сохраните элемент перед удалением из списка
   ```dart
   final removedItem = _items[index];
   _items.removeAt(index);
   _listKey.currentState?.removeItem(
     index,
     (context, animation) => _buildItem(removedItem, animation),
   );
   ```

---

## 4. Пакеты Lottie / Rive

### Что это такое?
- **Lottie** — библиотека для воспроизведения анимаций, созданных в Adobe After Effects и экспортированных как JSON (формат Bodymovin)
- **Rive** — интерактивный формат анимаций с поддержкой state machines

### Как использовать Lottie?
```dart
// Добавьте в pubspec.yaml
dependencies:
  lottie: ^3.3.1

// Использование
Lottie.asset('assets/animation.json')      // Локальный файл
Lottie.network('https://..../anim.json')   // Из сети

// С контроллером для управления
Lottie.asset(
  'assets/animation.json',
  controller: _controller,
  repeat: false,
)
```

### Когда применять?
- **Lottie**: загрузочные индикаторы, успех/ошибка, иллюстрации, splash-экраны
- **Rive**: интерактивные анимации, игровые элементы, сложные UI с состояниями

| Критерий | Lottie | Rive |
|----------|--------|------|
| Формат | JSON (After Effects) | .riv (Rive Editor) |
| Интерактивность | Базовая | Продвинутая (state machines) |
| Размер файлов | Может быть большим | Обычно меньше |
| Инструмент создания | Adobe After Effects | Rive Editor (бесплатный) |
| Популярность | Очень высокая | Растёт |

### ⚠️ Типичные ошибки и подводные камни

1. **Большой размер JSON-файлов Lottie**
   - Сложные анимации могут весить несколько мегабайт
   - Решение: оптимизируйте в After Effects, используйте сжатие, загружайте из сети для редких анимаций

2. **Отсутствие fallback при загрузке из сети**
   - Сеть может быть недоступна, анимация не загрузится
   - Решение: всегда используйте `errorBuilder`
   ```dart
   Lottie.network(
     url,
     errorBuilder: (context, error, stackTrace) {
       return Icon(Icons.error); // Fallback виджет
     },
   )
   ```

---

## 5. AnimatedSwitcher: Смена контента с анимацией

### Что это такое?
**AnimatedSwitcher** — виджет, который автоматически анимирует переход между двумя дочерними виджетами при их смене.

### Как использовать?
```dart
AnimatedSwitcher(
  duration: const Duration(milliseconds: 500),
  transitionBuilder: (child, animation) {
    return FadeTransition(opacity: animation, child: child);
  },
  child: Text(
    '$_counter',
    key: ValueKey<int>(_counter), // ВАЖНО: уникальный ключ!
  ),
)
```

### Примеры transitionBuilder
```dart
// Fade (по умолчанию)
(child, animation) => FadeTransition(opacity: animation, child: child)

// Scale
(child, animation) => ScaleTransition(scale: animation, child: child)

// Slide
(child, animation) => SlideTransition(
  position: Tween<Offset>(begin: Offset(0, 1), end: Offset.zero).animate(animation),
  child: child,
)

// Комбинированный
(child, animation) => ScaleTransition(
  scale: animation,
  child: FadeTransition(opacity: animation, child: child),
)
```

### Когда применять?
- Смена текста/чисел (счётчики, статусы)
- Переключение между состояниями UI
- Смена изображений в галерее
- Табы и переключатели контента

### ⚠️ Типичные ошибки и подводные камни

1. **Забыть указать уникальный key для child**
   - AnimatedSwitcher не поймёт, что виджет изменился
   - Решение: ВСЕГДА используйте `key: ValueKey(...)` или `Key(...)`
   ```dart
   child: Text('$value', key: ValueKey(value)) // ✅ Правильно
   child: Text('$value') // ❌ Анимация не сработает
   ```

2. **Одинаковые key для разных состояний**
   - Если key не меняется, AnimatedSwitcher думает, что это тот же виджет
   - Решение: key должен отражать реальное изменение
   ```dart
   key: ValueKey(_isLoading ? 'loading' : 'content')
   ```

---

## 6. PageView с анимированными индикаторами

### Что это такое?
**PageView** — виджет для создания прокручиваемых страниц (как в onboarding). Комбинируется с анимированными индикаторами для визуального отслеживания текущей страницы.

### Как сделать анимированные индикаторы?
```dart
// Индикатор с AnimatedContainer
AnimatedContainer(
  duration: const Duration(milliseconds: 300),
  width: isActive ? 32 : 12,  // Растягивается при активации
  height: 12,
  decoration: BoxDecoration(
    color: isActive ? Colors.white : Colors.white38,
    borderRadius: BorderRadius.circular(6),
  ),
)
```

### Когда применять?
- Onboarding экраны
- Карусели изображений
- Туториалы и обучающие экраны
- Галереи с превью

### ⚠️ Типичные ошибки и подводные камни

1. **Не использовать PageController**
   - Без контроллера невозможно программно переключать страницы
   - Решение: создайте `PageController` и передайте в `PageView`

2. **Забыть вызвать `dispose()` для PageController**
   - Утечка памяти
   - Решение: `_pageController.dispose()` в `dispose()` виджета

---

## Краткая шпаргалка

| Техника | Основной виджет | Ключевой момент |
|---------|-----------------|-----------------|
| Staggered | AnimationController + Interval | Один контроллер, разные интервалы |
| Hero | Hero(tag: ...) | Уникальный tag на обоих экранах |
| AnimatedList | GlobalKey<AnimatedListState> | Синхронизация данных и виджета |
| Lottie | Lottie.asset/network | errorBuilder для fallback |
| AnimatedSwitcher | key: ValueKey(...) | Уникальный key для child |
| PageView | PageController | dispose() контроллера |

---

## Полезные ресурсы

- [Flutter Animation Docs](https://docs.flutter.dev/ui/animations)
- [Lottie Files](https://lottiefiles.com/) - бесплатные Lottie анимации
- [Rive](https://rive.app/) - создание интерактивных анимаций
- [Flutter Implicit Animations](https://docs.flutter.dev/ui/animations/implicit-animations)
