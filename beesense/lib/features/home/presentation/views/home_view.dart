import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/image_carousel.dart';
import '../widgets/article_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../../data/models/article_model.dart';

/// View de Home seguindo MVVM
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  // Dados mockados - em produção viriam de um provider/repository
  final List<String> carouselImages = [
    'https://images.unsplash.com/photo-1581833971358-2c8b550f87b3?w=800',
    'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
  ];
  
  final List<String> carouselCaptions = [
    'Caixa de abelha sem ferrão',
    '',
  ];

  final List<ArticleModel> articles = [
    ArticleModel(
      id: '1',
      title: 'Mel de melhor qualidade',
      description: 'A seletividade alimentar das abelhas sem ferrão levam a um mel mais nu...',
      imageUrl: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=200',
      publishedAt: DateTime(2025, 9, 7, 15, 45),
    ),
    ArticleModel(
      id: '2',
      title: 'Montagem da isca',
      description: 'A estrutura da isca afeta diretamente o índice de captura',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
      publishedAt: DateTime(2025, 8, 22, 12, 12),
    ),
    ArticleModel(
      id: '3',
      title: 'Saúde das abelhas',
      description: 'A proliferação e produção de mel está diretamente relacionada à saú...',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
      publishedAt: DateTime(2025, 8, 17, 23, 51),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              // Indicador de notificação
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        title: const Text(
          'BeeSense',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          // Avatar do usuário
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const NetworkImage(
                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
              ),
              onBackgroundImageError: (_, __) {},
              child: const Text(
                'U',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Seção de boas-vindas
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      children: [
                        TextSpan(text: 'Bem vindo à '),
                        TextSpan(
                          text: 'BeeSense!',
                          style: TextStyle(color: AppColors.primaryGreen),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ImageCarousel(
                    imageUrls: carouselImages,
                    captions: carouselCaptions,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Conhecer sobre as abelhas sem ferrão é melhorar a qualidade do nosso país!',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            // Seção de Informativos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Informativos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () {
                      // TODO: Navegar para lista completa
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Lista de artigos
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return ArticleCard(
                  article: article,
                  onTap: () {
                    context.push('/article/${article.id}');
                  },
                  onFavorite: () {
                    // TODO: Implementar favoritar
                  },
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentItem: BottomNavItem.home,
        onTap: (item) {
          switch (item) {
            case BottomNavItem.home:
              // Já está na home
              break;
            case BottomNavItem.baits:
              context.push('/baits');
              break;
            case BottomNavItem.profile:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }
}
