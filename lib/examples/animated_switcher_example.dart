import 'package:flutter/material.dart';

/// Пример AnimatedSwitcher с различными transitionBuilder
/// 
/// AnimatedSwitcher автоматически анимирует переход между двумя виджетами.
/// 
/// Ключевые концепции:
/// - Важно использовать уникальные key для каждого child
/// - transitionBuilder определяет тип анимации
/// - duration управляет длительностью
/// - Можно комбинировать несколько анимаций

class AnimatedSwitcherExample extends StatefulWidget {
  const AnimatedSwitcherExample({super.key});

  @override
  State<AnimatedSwitcherExample> createState() => _AnimatedSwitcherExampleState();
}

class _AnimatedSwitcherExampleState extends State<AnimatedSwitcherExample> {
  int _counter = 0;
  int _selectedImageIndex = 0;
  TransitionType _selectedTransition = TransitionType.fade;
  
  final List<String> _images = [
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
    'https://images.unsplash.com/photo-1505142468610-359e7d316be0?w=400',
    'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400',
    'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=400',
  ];
  
  final List<Color> _colors = [
    const Color(0xFF2E86AB),
    const Color(0xFF1B4965),
    const Color(0xFF2D6A4F),
    const Color(0xFFD4A373),
  ];

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _nextImage() {
    setState(() {
      _selectedImageIndex = (_selectedImageIndex + 1) % _images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F23),
      appBar: AppBar(
        title: const Text('AnimatedSwitcher'),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Секция выбора типа перехода
            _buildTransitionSelector(),
            
            const SizedBox(height: 32),
            
            // Пример с числом
            _buildCounterDemo(),
            
            const SizedBox(height: 32),
            
            // Пример с изображениями
            _buildImageDemo(),
            
            const SizedBox(height: 32),
            
            // Пример с текстом
            _buildTextDemo(),
            
            const SizedBox(height: 32),
            
            // Пример с контентом
            _buildContentDemo(),
          ],
        ),
      ),
    );
  }

  Widget _buildTransitionSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Тип перехода:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: TransitionType.values.map((type) {
              final isSelected = type == _selectedTransition;
              return ChoiceChip(
                label: Text(type.name),
                selected: isSelected,
                onSelected: (_) => setState(() => _selectedTransition = type),
                backgroundColor: const Color(0xFF2D2D44),
                selectedColor: const Color(0xFF6366F1),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterDemo() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Счётчик с анимацией',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          
          // AnimatedSwitcher для числа
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: _getTransitionBuilder(),
            child: Text(
              '$_counter',
              // Ключ важен для AnimatedSwitcher!
              key: ValueKey<int>(_counter),
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          ElevatedButton.icon(
            onPressed: _incrementCounter,
            icon: const Icon(Icons.add),
            label: const Text('Увеличить'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF6366F1),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageDemo() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            'Смена изображений',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // AnimatedSwitcher для изображения
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: _getTransitionBuilder(),
              child: Container(
                key: ValueKey<int>(_selectedImageIndex),
                height: 200,
                width: double.infinity,
                color: _colors[_selectedImageIndex],
                child: Image.network(
                  _images[_selectedImageIndex],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: _colors[_selectedImageIndex],
                      child: const Icon(
                        Icons.landscape,
                        size: 60,
                        color: Colors.white54,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: _colors[_selectedImageIndex],
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white54,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Индикаторы
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_images.length, (index) {
              final isSelected = index == _selectedImageIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedImageIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isSelected ? 24 : 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: isSelected ? _colors[index] : Colors.white24,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              );
            }),
          ),
          
          const SizedBox(height: 12),
          
          TextButton.icon(
            onPressed: _nextImage,
            icon: const Icon(Icons.navigate_next, color: Colors.white70),
            label: const Text(
              'Следующее',
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextDemo() {
    final texts = ['Привет!', 'Hello!', 'Bonjour!', '你好!', 'Hola!'];
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF10B981).withValues(alpha: 0.8),
            const Color(0xFF059669).withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            'Смена текста',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: _getTransitionBuilder(),
            child: Text(
              texts[_counter % texts.length],
              key: ValueKey<String>(texts[_counter % texts.length]),
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          
          const SizedBox(height: 8),
          Text(
            'Нажмите счётчик выше для смены',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentDemo() {
    return _ContentSwitcherDemo(
      transitionBuilder: _getTransitionBuilder(),
    );
  }

  /// Возвращает transitionBuilder в зависимости от выбранного типа
  Widget Function(Widget, Animation<double>) _getTransitionBuilder() {
    switch (_selectedTransition) {
      case TransitionType.fade:
        return (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        };
        
      case TransitionType.scale:
        return (child, animation) {
          return ScaleTransition(scale: animation, child: child);
        };
        
      case TransitionType.rotation:
        return (child, animation) {
          return RotationTransition(
            turns: Tween(begin: 0.5, end: 1.0).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          );
        };
        
      case TransitionType.slideUp:
        return (child, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, 1.0),
              end: Offset.zero,
            ).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          );
        };
        
      case TransitionType.slideLeft:
        return (child, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          );
        };
        
      case TransitionType.combined:
        return (child, animation) {
          return ScaleTransition(
            scale: animation,
            child: FadeTransition(
              opacity: animation,
              child: RotationTransition(
                turns: Tween(begin: 0.8, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
                child: child,
              ),
            ),
          );
        };
    }
  }
}

/// Виджет для демонстрации смены контента
class _ContentSwitcherDemo extends StatefulWidget {
  final Widget Function(Widget, Animation<double>) transitionBuilder;

  const _ContentSwitcherDemo({required this.transitionBuilder});

  @override
  State<_ContentSwitcherDemo> createState() => _ContentSwitcherDemoState();
}

class _ContentSwitcherDemoState extends State<_ContentSwitcherDemo> {
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Смена контента',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch(
                value: _showDetails,
                onChanged: (value) => setState(() => _showDetails = value),
                activeColor: const Color(0xFF6366F1),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: widget.transitionBuilder,
            child: _showDetails ? _buildDetailView() : _buildCompactView(),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactView() {
    return Container(
      key: const ValueKey('compact'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D44),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Flutter Developer',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white38),
        ],
      ),
    );
  }

  Widget _buildDetailView() {
    return Container(
      key: const ValueKey('detail'),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF6366F1).withValues(alpha: 0.3),
            const Color(0xFF8B5CF6).withValues(alpha: 0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF6366F1).withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.5),
                  blurRadius: 20,
                ),
              ],
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 48),
          ),
          const SizedBox(height: 16),
          const Text(
            'John Doe',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Flutter Developer',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 16),
          const Text(
            'Опытный разработчик мобильных приложений с фокусом на Flutter и Dart. Создаю красивые и функциональные интерфейсы.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, height: 1.5),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialButton(Icons.code, const Color(0xFF10B981)),
              const SizedBox(width: 12),
              _buildSocialButton(Icons.link, const Color(0xFF3B82F6)),
              const SizedBox(width: 12),
              _buildSocialButton(Icons.email, const Color(0xFFF59E0B)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

/// Типы переходов для демонстрации
enum TransitionType {
  fade,
  scale,
  rotation,
  slideUp,
  slideLeft,
  combined,
}
