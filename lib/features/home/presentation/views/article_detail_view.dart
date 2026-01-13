import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/article_model.dart';
import '../widgets/article_card.dart';

class ArticleDetailView extends ConsumerWidget {
  final String articleId;

  const ArticleDetailView({
    super.key,
    required this.articleId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock data - em produção viria de um provider
    final article = ArticleModel(
      id: articleId,
      title: 'Caixa de abelha sem ferrão',
      subtitle: 'Saiba sobre iscas de captura',
      description: 'A estrutura da isca afeta diretamente o índice de captura',
      imageUrl: 'https://images.unsplash.com/photo-1581833971358-2c8b550f87b3?w=800',
      publishedAt: DateTime(2025, 10, 12),
      content: '''
As caixas de abelhas sem ferrão desempenham um papel fundamental no manejo sustentável de espécies nativas, proporcionando um ambiente seguro e controlado para o desenvolvimento das colônias, reprodução e armazenamento de mel, pólen e própolis. Essas estruturas também facilitam o manejo para os meliponicultores, permitindo a inspeção, divisão e coleta de produtos sem causar estresse excessivo às abelhas.

As caixas artificiais contribuem para a preservação das abelhas sem ferrão, que frequentemente são ameaçadas pela destruição de habitats. Com essas estruturas, é possível criar e multiplicar colônias em áreas urbanas e rurais, fortalecendo a polinização de plantas nativas e agrícolas, beneficiando tanto o meliponicultor quanto desempenhando um papel essencial na conservação da biodiversidade e no equilíbrio ecológico.
      ''',
    );

    final relatedArticles = [
      ArticleModel(
        id: '2',
        title: 'Mel de melhor qualidade',
        description: 'A seletividade alimentar das abelhas sem ferrão levam a um mel mais nu...',
        imageUrl: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=200',
        publishedAt: DateTime(2025, 9, 7, 15, 45),
      ),
      ArticleModel(
        id: '3',
        title: 'Montagem da isca',
        description: 'A estrutura da isca afeta diretamente o índice de captura',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
        publishedAt: DateTime(2025, 8, 22, 12, 12),
      ),
      ArticleModel(
        id: '4',
        title: 'Saúde das abelhas',
        description: 'A proliferação e produção de mel está diretamente relacionada à saú...',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
        publishedAt: DateTime(2025, 8, 17, 23, 51),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          article.title.length > 20
              ? '${article.title.substring(0, 20)}...'
              : article.title,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
              // TODO: Implementar favoritar
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Implementar menu de opções
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem principal
            ClipRRect(
              child: Image.network(
                article.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 64),
                ),
              ),
            ),
            // Conteúdo
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título e subtítulo
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (article.subtitle != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      article.subtitle!,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  // Botão Acessar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Implementar ação
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Acessar'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Data
                  Text(
                    DateFormat('dd/MM/yyyy').format(article.publishedAt),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Conteúdo do artigo
                  if (article.content != null)
                    Text(
                      article.content!,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  const SizedBox(height: 32),
                  // Seção de artigos relacionados
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Relacionados',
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
                  const SizedBox(height: 16),
                  // Lista de artigos relacionados
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: relatedArticles.length,
                    itemBuilder: (context, index) {
                      final relatedArticle = relatedArticles[index];
                      return ArticleCard(
                        article: relatedArticle,
                        onTap: () {
                          context.pushReplacement('/article/${relatedArticle.id}');
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
