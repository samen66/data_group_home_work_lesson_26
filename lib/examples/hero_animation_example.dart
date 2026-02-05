import 'package:flutter/material.dart';

/// Пример Hero-анимации между экранами
/// 
/// Hero-анимация - это переход элемента между двумя экранами,
/// где элемент "летит" от одной позиции к другой.
/// 
/// Ключевые концепции:
/// - Hero виджет оборачивает элемент, который будет анимироваться
/// - tag должен быть уникальным и одинаковым на обоих экранах
/// - Flutter автоматически анимирует переход между экранами

// Модель данных для элемента
class HeroItem {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final Color color;

  const HeroItem({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.color,
  });
}

// Тестовые данные
final List<HeroItem> heroItems = [
  const HeroItem(
    id: '1',
    title: 'Горы',
    description: 'Величественные горные вершины покрытые снегом. Здесь можно найти покой и умиротворение вдали от городской суеты. Идеальное место для медитации и размышлений о жизни.',
    imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
    color: Color(0xFF2E86AB),
  ),
  const HeroItem(
    id: '2',
    title: 'Океан',
    description: 'Бескрайние просторы синего океана. Волны разбиваются о скалы, создавая музыку природы. Океан - это символ свободы и бесконечности.',
    imageUrl: 'https://images.unsplash.com/photo-1505142468610-359e7d316be0?w=400',
    color: Color(0xFF1B4965),
  ),
  const HeroItem(
    id: '3',
    title: 'Лес',
    description: 'Густой зелёный лес полный жизни. Деревья шумят на ветру, птицы поют свои песни. Природа во всей своей красоте и гармонии.',
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400',
    color: Color(0xFF2D6A4F),
  ),
  const HeroItem(
    id: '4',
    title: 'Пустыня',
    description: 'Золотые дюны простираются до горизонта. Пустыня - место контрастов: жаркий день и холодная ночь, песчаные бури и звёздное небо.',
    imageUrl: 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=400',
    color: Color(0xFFD4A373),
  ),
];

class HeroAnimationExample extends StatelessWidget {
  const HeroAnimationExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        title: const Text('Hero Animation'),
        backgroundColor: const Color(0xFF1B263B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: heroItems.length,
        itemBuilder: (context, index) {
          final item = heroItems[index];
          return _HeroItemCard(item: item);
        },
      ),
    );
  }
}

class _HeroItemCard extends StatelessWidget {
  final HeroItem item;

  const _HeroItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 500),
            reverseTransitionDuration: const Duration(milliseconds: 400),
            pageBuilder: (context, animation, secondaryAnimation) {
              return HeroDetailScreen(item: item);
            },
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: item.color.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Hero виджет для изображения
              Hero(
                tag: 'hero-image-${item.id}',
                child: Container(
                  decoration: BoxDecoration(
                    color: item.color,
                  ),
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: item.color,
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
                        color: item.color,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white54,
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Градиент внизу
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
              ),
              // Hero виджет для заголовка
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Hero(
                  tag: 'hero-title-${item.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      item.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Экран деталей с Hero-анимацией и staggered появлением деталей
class HeroDetailScreen extends StatefulWidget {
  final HeroItem item;

  const HeroDetailScreen({super.key, required this.item});

  @override
  State<HeroDetailScreen> createState() => _HeroDetailScreenState();
}

class _HeroDetailScreenState extends State<HeroDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _descriptionOpacity;
  late Animation<Offset> _descriptionSlide;
  late Animation<double> _buttonOpacity;
  late Animation<double> _buttonScale;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    // Плавное появление описания
    _descriptionOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.7, curve: Curves.easeOut),
      ),
    );
    
    _descriptionSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.7, curve: Curves.easeOut),
      ),
    );
    
    // Появление кнопки
    _buttonOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _buttonScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.elasticOut),
      ),
    );
    
    // Задержка перед началом анимации контента
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: widget.item.color,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Hero(
                tag: 'hero-title-${widget.item.id}',
                child: Material(
                  color: Colors.transparent,
                  child: Text(
                    widget.item.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black45,
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              background: Hero(
                tag: 'hero-image-${widget.item.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      widget.item.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: widget.item.color);
                      },
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.5),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Описание с анимацией
                      SlideTransition(
                        position: _descriptionSlide,
                        child: FadeTransition(
                          opacity: _descriptionOpacity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Описание',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: widget.item.color,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                widget.item.description,
                                style: const TextStyle(
                                  fontSize: 16,
                                  height: 1.6,
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 24),
                              _buildInfoRow(Icons.location_on, 'Локация'),
                              _buildInfoRow(Icons.access_time, 'Лучшее время для визита'),
                              _buildInfoRow(Icons.camera_alt, 'Идеально для фотографий'),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Кнопка с анимацией
                      Center(
                        child: ScaleTransition(
                          scale: _buttonScale,
                          child: FadeTransition(
                            opacity: _buttonOpacity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Добавлено: ${widget.item.title}'),
                                    backgroundColor: widget.item.color,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.favorite_border),
                              label: const Text('Добавить в избранное'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: widget.item.color,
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
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: widget.item.color, size: 24),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
