import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Пример использования Lottie для анимаций
/// 
/// Lottie - это библиотека для воспроизведения анимаций,
/// созданных в Adobe After Effects и экспортированных как JSON.
/// 
/// Когда использовать:
/// - Сложные анимации (загрузка, успех, ошибка)
/// - Иллюстрации с анимацией
/// - Микровзаимодействия
/// - Когда нужна детальная анимация, которую сложно создать кодом

class LottieExample extends StatefulWidget {
  const LottieExample({super.key});

  @override
  State<LottieExample> createState() => _LottieExampleState();
}

class _LottieExampleState extends State<LottieExample> {
  // Состояние загрузки для демонстрации
  LoadingState _loadingState = LoadingState.idle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        title: const Text('Lottie Animations'),
        backgroundColor: const Color(0xFF1A1A1A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Демонстрация состояний загрузки
            _buildStateDemo(),
            
            const SizedBox(height: 32),
            
            // Примеры различных Lottie анимаций
            const Text(
              'Примеры анимаций',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            
            // Сетка с примерами
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.85,
              children: [
                _buildAnimationCard(
                  'Загрузка',
                  'https://assets2.lottiefiles.com/packages/lf20_p8bfn5to.json',
                  const Color(0xFF3B82F6),
                ),
                _buildAnimationCard(
                  'Успех',
                  'https://assets4.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                  const Color(0xFF10B981),
                ),
                _buildAnimationCard(
                  'Ошибка',
                  'https://assets9.lottiefiles.com/packages/lf20_qpwbiyxf.json',
                  const Color(0xFFEF4444),
                ),
                _buildAnimationCard(
                  'Пустой список',
                  'https://assets10.lottiefiles.com/packages/lf20_ydo1amjm.json',
                  const Color(0xFF8B5CF6),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Интерактивная анимация
            _buildInteractiveAnimation(),
          ],
        ),
      ),
    );
  }

  Widget _buildStateDemo() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A1A2E),
            const Color(0xFF16213E),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Демо: Состояния загрузки',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          
          // Отображение текущего состояния
          SizedBox(
            height: 150,
            child: _buildCurrentState(),
          ),
          
          const SizedBox(height: 20),
          
          // Кнопки управления
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _buildStateButton('Загрузка', LoadingState.loading, const Color(0xFF3B82F6)),
              _buildStateButton('Успех', LoadingState.success, const Color(0xFF10B981)),
              _buildStateButton('Ошибка', LoadingState.error, const Color(0xFFEF4444)),
              _buildStateButton('Сброс', LoadingState.idle, const Color(0xFF6B7280)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentState() {
    switch (_loadingState) {
      case LoadingState.idle:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.touch_app,
                size: 48,
                color: Colors.white.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 8),
              Text(
                'Нажмите кнопку',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        );
      case LoadingState.loading:
        return Lottie.network(
          'https://assets2.lottiefiles.com/packages/lf20_p8bfn5to.json',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallbackAnimation(Icons.hourglass_empty, 'Загрузка...');
          },
        );
      case LoadingState.success:
        return Lottie.network(
          'https://assets4.lottiefiles.com/packages/lf20_jbrw3hcz.json',
          fit: BoxFit.contain,
          repeat: false,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallbackAnimation(Icons.check_circle, 'Успех!');
          },
        );
      case LoadingState.error:
        return Lottie.network(
          'https://assets9.lottiefiles.com/packages/lf20_qpwbiyxf.json',
          fit: BoxFit.contain,
          repeat: false,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallbackAnimation(Icons.error, 'Ошибка!');
          },
        );
    }
  }

  Widget _buildFallbackAnimation(IconData icon, String text) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: 0.5 + (value * 0.5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 64, color: Colors.white70),
                const SizedBox(height: 8),
                Text(
                  text,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStateButton(String label, LoadingState state, Color color) {
    final isSelected = _loadingState == state;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: ElevatedButton(
        onPressed: () => setState(() => _loadingState = state),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? color : color.withValues(alpha: 0.3),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(label),
      ),
    );
  }

  Widget _buildAnimationCard(String title, String url, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Lottie.network(
                url,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: color.withValues(alpha: 0.1),
                    child: Center(
                      child: Icon(
                        Icons.animation,
                        size: 48,
                        color: color,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(18),
              ),
            ),
            child: Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveAnimation() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            'Интерактивная анимация',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Нажмите на сердце',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          const _LikeButton(),
        ],
      ),
    );
  }
}

/// Интерактивная кнопка "Лайк" с Lottie анимацией
class _LikeButton extends StatefulWidget {
  const _LikeButton();

  @override
  State<_LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<_LikeButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      if (_isLiked) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleLike,
      child: SizedBox(
        width: 120,
        height: 120,
        child: Lottie.network(
          'https://assets3.lottiefiles.com/packages/lf20_fnjha2wd.json',
          controller: _controller,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback анимация если Lottie не загрузился
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                _isLiked ? Icons.favorite : Icons.favorite_border,
                size: 80,
                color: _isLiked ? Colors.red : Colors.white38,
              ),
            );
          },
        ),
      ),
    );
  }
}

enum LoadingState { idle, loading, success, error }
