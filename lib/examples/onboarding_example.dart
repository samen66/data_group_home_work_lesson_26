import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Пример Onboarding с PageView и анимированными индикаторами
/// 
/// Демонстрирует:
/// - PageView для свайпа между экранами
/// - Анимированные индикаторы страниц
/// - Staggered анимации контента на каждой странице
/// - Плавные переходы между страницами

class OnboardingExample extends StatefulWidget {
  const OnboardingExample({super.key});

  @override
  State<OnboardingExample> createState() => _OnboardingExampleState();
}

class _OnboardingExampleState extends State<OnboardingExample> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Добро пожаловать',
      description: 'Откройте для себя мир потрясающих анимаций с Flutter. Создавайте плавные и красивые интерфейсы.',
      lottieUrl: 'https://assets5.lottiefiles.com/packages/lf20_xyadoh9h.json',
      gradientColors: [const Color(0xFF667EEA), const Color(0xFF764BA2)],
      icon: Icons.rocket_launch,
    ),
    OnboardingPage(
      title: 'Изучайте легко',
      description: 'Интерактивные примеры помогут вам быстро освоить Hero, AnimatedList и другие техники анимации.',
      lottieUrl: 'https://assets9.lottiefiles.com/packages/lf20_kkflmtur.json',
      gradientColors: [const Color(0xFF11998E), const Color(0xFF38EF7D)],
      icon: Icons.school,
    ),
    OnboardingPage(
      title: 'Создавайте шедевры',
      description: 'Применяйте полученные знания для создания уникальных пользовательских интерфейсов.',
      lottieUrl: 'https://assets3.lottiefiles.com/packages/lf20_rovf9gzu.json',
      gradientColors: [const Color(0xFFFC466B), const Color(0xFF3F5EFB)],
      icon: Icons.palette,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      // Завершение онбординга
      Navigator.of(context).pop();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Анимированный градиентный фон
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _pages[_currentPage].gradientColors,
              ),
            ),
          ),
          
          // PageView с контентом
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              return _OnboardingPageWidget(
                page: _pages[index],
                isActive: index == _currentPage,
              );
            },
          ),
          
          // Верхняя панель с кнопкой пропуска
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Пропустить',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          
          // Нижняя панель с индикаторами и кнопками
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                bottom: MediaQuery.of(context).padding.bottom + 24,
                top: 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Анимированные индикаторы страниц
                  _PageIndicators(
                    count: _pages.length,
                    currentIndex: _currentPage,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Кнопки навигации
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Кнопка "Назад"
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: _currentPage > 0 ? 1.0 : 0.0,
                        child: TextButton.icon(
                          onPressed: _currentPage > 0 ? _previousPage : null,
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          label: const Text(
                            'Назад',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      
                      // Кнопка "Далее" или "Начать"
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        child: ElevatedButton(
                          onPressed: _nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: _pages[_currentPage].gradientColors[0],
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 8,
                            shadowColor: Colors.black38,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _currentPage < _pages.length - 1 ? 'Далее' : 'Начать',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                _currentPage < _pages.length - 1
                                    ? Icons.arrow_forward
                                    : Icons.check,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Виджет индикаторов страниц с анимацией
class _PageIndicators extends StatelessWidget {
  final int count;
  final int currentIndex;

  const _PageIndicators({
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 32 : 12,
          height: 12,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white38,
            borderRadius: BorderRadius.circular(6),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.5),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}

/// Виджет страницы онбординга с staggered анимациями
class _OnboardingPageWidget extends StatefulWidget {
  final OnboardingPage page;
  final bool isActive;

  const _OnboardingPageWidget({
    required this.page,
    required this.isActive,
  });

  @override
  State<_OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<_OnboardingPageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _iconOpacity;
  late Animation<double> _iconScale;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _titleSlide;
  late Animation<double> _descriptionOpacity;
  late Animation<Offset> _descriptionSlide;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Анимация иконки/Lottie
    _iconOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    _iconScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
      ),
    );

    // Анимация заголовка
    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
      ),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
      ),
    );

    // Анимация описания
    _descriptionOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
      ),
    );
    _descriptionSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
      ),
    );

    if (widget.isActive) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(_OnboardingPageWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Lottie анимация или fallback иконка
              ScaleTransition(
                scale: _iconScale,
                child: FadeTransition(
                  opacity: _iconOpacity,
                  child: SizedBox(
                    height: 250,
                    child: Lottie.network(
                      widget.page.lottieUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          padding: const EdgeInsets.all(40),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.page.icon,
                            size: 100,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Заголовок
              SlideTransition(
                position: _titleSlide,
                child: FadeTransition(
                  opacity: _titleOpacity,
                  child: Text(
                    widget.page.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Описание
              SlideTransition(
                position: _descriptionSlide,
                child: FadeTransition(
                  opacity: _descriptionOpacity,
                  child: Text(
                    widget.page.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ),
              
              // Отступ для нижней панели
              const SizedBox(height: 150),
            ],
          ),
        );
      },
    );
  }
}

/// Модель данных для страницы онбординга
class OnboardingPage {
  final String title;
  final String description;
  final String lottieUrl;
  final List<Color> gradientColors;
  final IconData icon;

  const OnboardingPage({
    required this.title,
    required this.description,
    required this.lottieUrl,
    required this.gradientColors,
    required this.icon,
  });
}
