import 'package:flutter/material.dart';

/// Пример AnimatedList - анимации появления/удаления элементов списка
/// 
/// AnimatedList автоматически анимирует добавление и удаление элементов.
/// 
/// Ключевые концепции:
/// - Используйте GlobalKey<AnimatedListState> для доступа к состоянию
/// - insertItem() и removeItem() для добавления/удаления с анимацией
/// - Обязательно синхронизируйте данные списка с виджетом

class AnimatedListExample extends StatefulWidget {
  const AnimatedListExample({super.key});

  @override
  State<AnimatedListExample> createState() => _AnimatedListExampleState();
}

class _AnimatedListExampleState extends State<AnimatedListExample> {
  // Ключ для доступа к состоянию AnimatedList
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  
  // Данные списка
  final List<TodoItem> _items = [];
  
  // Счётчик для генерации уникальных ID
  int _counter = 0;
  
  // Контроллер для ввода текста
  final TextEditingController _textController = TextEditingController();
  
  // Флаг инициализации
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Добавляем начальные элементы после первого кадра
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _addInitialItems();
    });
  }

  Future<void> _addInitialItems() async {
    final initialItems = [
      'Изучить AnimatedList',
      'Создать красивый UI',
      'Добавить анимации',
    ];
    
    for (int i = 0; i < initialItems.length; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (mounted) {
        _addItem(initialItems[i]);
      }
    }
    
    if (mounted) {
      setState(() => _isInitialized = true);
    }
  }

  void _addItem([String? text]) {
    final newItem = TodoItem(
      id: _counter++,
      title: text ?? 'Задача $_counter',
      isCompleted: false,
    );
    
    final index = _items.length;
    _items.add(newItem);
    
    // Анимируем добавление
    _listKey.currentState?.insertItem(
      index,
      duration: const Duration(milliseconds: 400),
    );
    
    setState(() {}); // Обновляем статистику
  }

  void _removeItem(int index) {
    if (index < 0 || index >= _items.length) return;
    
    final removedItem = _items.removeAt(index);
    
    // Анимируем удаление
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildRemovedItem(removedItem, animation),
      duration: const Duration(milliseconds: 400),
    );
    
    setState(() {}); // Обновляем статистику
  }

  void _toggleComplete(int index) {
    if (index < 0 || index >= _items.length) return;
    
    setState(() {
      _items[index] = _items[index].copyWith(
        isCompleted: !_items[index].isCompleted,
      );
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('AnimatedList'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _items.isNotEmpty ? _clearAll : null,
            tooltip: 'Очистить всё',
          ),
        ],
      ),
      body: Column(
        children: [
          // Поле ввода новой задачи
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Новая задача...',
                      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                      filled: true,
                      fillColor: const Color(0xFF2D2D2D),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        _addItem(value);
                        _textController.clear();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6366F1).withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () {
                      if (_textController.text.isNotEmpty) {
                        _addItem(_textController.text);
                        _textController.clear();
                      } else {
                        _addItem();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Статистика
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard(
                  'Всего',
                  _items.length.toString(),
                  const Color(0xFF6366F1),
                ),
                _buildStatCard(
                  'Выполнено',
                  _items.where((i) => i.isCompleted).length.toString(),
                  const Color(0xFF10B981),
                ),
                _buildStatCard(
                  'В работе',
                  _items.where((i) => !i.isCompleted).length.toString(),
                  const Color(0xFFF59E0B),
                ),
              ],
            ),
          ),
          
          // Список задач - AnimatedList ВСЕГДА рендерится
          Expanded(
            child: Stack(
              children: [
                AnimatedList(
                  key: _listKey,
                  initialItemCount: _items.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index, animation) {
                    if (index >= _items.length) return const SizedBox.shrink();
                    return _buildItem(_items[index], index, animation);
                  },
                ),
                // Показываем empty state поверх, если список пуст
                if (_items.isEmpty && _isInitialized)
                  _buildEmptyState(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addItem(),
        backgroundColor: const Color(0xFF6366F1),
        icon: const Icon(Icons.add),
        label: const Text('Добавить'),
      ),
    );
  }

  /// Виджет элемента списка
  Widget _buildItem(TodoItem item, int index, Animation<double> animation) {
    // Комбинируем несколько анимаций
    final slideAnimation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    ));

    final scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    ));

    return SlideTransition(
      position: slideAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: FadeTransition(
          opacity: animation,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildItemContent(item, index),
          ),
        ),
      ),
    );
  }

  /// Виджет для анимации удаления (использует сохранённый item)
  Widget _buildRemovedItem(TodoItem item, Animation<double> animation) {
    final slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1, 0),
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeInCubic,
    ));

    final scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeInCubic,
    ));

    return SlideTransition(
      position: slideAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: FadeTransition(
          opacity: animation,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildItemContent(item, -1, enabled: false),
          ),
        ),
      ),
    );
  }

  /// Содержимое элемента списка
  Widget _buildItemContent(TodoItem item, int index, {bool enabled = true}) {
    return GestureDetector(
      onTap: enabled ? () => _toggleComplete(index) : null,
      onHorizontalDragEnd: enabled ? (details) {
        // Свайп влево для удаления
        if (details.primaryVelocity != null && details.primaryVelocity! < -500) {
          _removeItem(index);
        }
      } : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.isCompleted
              ? const Color(0xFF1A3A2A)
              : const Color(0xFF2D2D2D),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: item.isCompleted
                ? const Color(0xFF10B981).withValues(alpha: 0.5)
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Чекбокс с анимацией
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: item.isCompleted
                    ? const Color(0xFF10B981)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: item.isCompleted
                      ? const Color(0xFF10B981)
                      : Colors.white38,
                  width: 2,
                ),
              ),
              child: item.isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
            const SizedBox(width: 16),
            // Текст задачи
            Expanded(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 16,
                  color: item.isCompleted
                      ? Colors.white54
                      : Colors.white,
                  decoration: item.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
                child: Text(item.title),
              ),
            ),
            // Кнопка удаления
            if (enabled)
              IconButton(
                icon: Icon(
                  Icons.close,
                  color: Colors.white.withValues(alpha: 0.5),
                  size: 20,
                ),
                onPressed: () => _removeItem(index),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 80,
            color: Colors.white.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Список пуст',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Добавьте первую задачу',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }

  void _clearAll() {
    if (_items.isEmpty) return;
    
    // Копируем длину списка
    final count = _items.length;
    
    // Удаляем элементы с анимацией последовательно
    for (int i = 0; i < count; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted && _items.isNotEmpty) {
          _removeItem(0); // Всегда удаляем первый элемент
        }
      });
    }
  }
}

/// Модель задачи
class TodoItem {
  final int id;
  final String title;
  final bool isCompleted;

  const TodoItem({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  TodoItem copyWith({
    int? id,
    String? title,
    bool? isCompleted,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
