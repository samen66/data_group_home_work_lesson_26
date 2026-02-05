import 'package:flutter/material.dart';

/// Пример Staggered-анимаций (последовательные эффекты через Interval)
/// 
/// Staggered анимация - это когда несколько анимаций запускаются с разными
/// задержками, создавая эффект "волны" или последовательного появления.
/// 
/// Ключевые концепции:
/// - Используется один AnimationController для всех анимаций
/// - Interval определяет, какую часть общего времени занимает каждая анимация
/// - CurvedAnimation с Interval позволяет настроить тайминг каждого элемента
class StaggeredAnimationExample extends StatefulWidget {
  const StaggeredAnimationExample({super.key});

  @override
  State<StaggeredAnimationExample> createState() => _StaggeredAnimationExampleState();
}

class _StaggeredAnimationExampleState extends State<StaggeredAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  // Анимации для разных элементов
  late Animation<double> _opacity1;
  late Animation<double> _opacity2;
  late Animation<double> _opacity3;
  late Animation<double> _opacity4;
  
  late Animation<Offset> _slide1;
  late Animation<Offset> _slide2;
  late Animation<Offset> _slide3;
  late Animation<Offset> _slide4;
  
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    
    // Один контроллер управляет всеми анимациями
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    // Настройка анимаций с разными интервалами
    // Interval(start, end) - где start и end от 0.0 до 1.0
    
    // Элемент 1: появляется с 0% до 25% общего времени
    _opacity1 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
      ),
    );
    _slide1 = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
      ),
    );
    
    // Элемент 2: появляется с 15% до 40% (перекрытие с первым)
    _opacity2 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.40, curve: Curves.easeOut),
      ),
    );
    _slide2 = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.40, curve: Curves.easeOut),
      ),
    );
    
    // Элемент 3: появляется с 30% до 55%
    _opacity3 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.30, 0.55, curve: Curves.easeOut),
      ),
    );
    _slide3 = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.30, 0.55, curve: Curves.easeOut),
      ),
    );
    
    // Элемент 4: появляется с 45% до 70%
    _opacity4 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.45, 0.70, curve: Curves.easeOut),
      ),
    );
    _slide4 = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.45, 0.70, curve: Curves.easeOut),
      ),
    );
    
    // Масштабирование кнопки: с 70% до 100%
    _scale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.70, 1.0, curve: Curves.elasticOut),
      ),
    );
    
    // Запускаем анимацию
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _restartAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      appBar: AppBar(
        title: const Text('Staggered Animation'),
        backgroundColor: const Color(0xFF16213e),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                
                // Заголовок с анимацией
                SlideTransition(
                  position: _slide1,
                  child: FadeTransition(
                    opacity: _opacity1,
                    child: const Text(
                      'Добро пожаловать!',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Подзаголовок
                SlideTransition(
                  position: _slide2,
                  child: FadeTransition(
                    opacity: _opacity2,
                    child: Text(
                      'Это пример staggered анимации',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Карточка 1
                SlideTransition(
                  position: _slide3,
                  child: FadeTransition(
                    opacity: _opacity3,
                    child: _buildInfoCard(
                      icon: Icons.animation,
                      title: 'Interval',
                      description: 'Определяет часть времени для анимации',
                      color: const Color(0xFF0f3460),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Карточка 2
                SlideTransition(
                  position: _slide4,
                  child: FadeTransition(
                    opacity: _opacity4,
                    child: _buildInfoCard(
                      icon: Icons.timeline,
                      title: 'CurvedAnimation',
                      description: 'Применяет кривую к части анимации',
                      color: const Color(0xFFe94560),
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // Кнопка с эффектом масштабирования
                Center(
                  child: ScaleTransition(
                    scale: _scale,
                    child: ElevatedButton.icon(
                      onPressed: _restartAnimation,
                      icon: const Icon(Icons.replay),
                      label: const Text('Повторить анимацию'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFe94560),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
