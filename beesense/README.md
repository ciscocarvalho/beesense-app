# BeeSense

Aplicação Flutter desenvolvida com arquitetura MVVM e Clean Architecture.

## 🏗 Arquitetura

O projeto segue uma arquitetura **Feature-First** com separação clara de responsabilidades:

```
lib/
├── core/                    # Funcionalidades compartilhadas
│   ├── constants/          # Constantes da aplicação
│   ├── errors/             # Tratamento de erros (Failures)
│   ├── network/            # Configuração do Dio
│   ├── router/             # Configuração do GoRouter
│   ├── theme/              # Temas da aplicação
│   └── utils/              # Utilitários (Logger, Result, etc.)
│
└── features/               # Funcionalidades organizadas por feature
    ├── auth/               # Feature de autenticação
    │   ├── data/           # Camada de dados
    │   │   ├── datasources/
    │   │   ├── models/
    │   │   └── repositories/
    │   ├── domain/          # Camada de domínio
    │   │   ├── entities/
    │   │   └── repositories/
    │   └── presentation/    # Camada de apresentação
    │       ├── views/
    │       ├── viewmodels/
    │       ├── widgets/
    │       └── providers/
    └── home/                # Feature de home
        └── presentation/
            └── views/
```

## 🛠 Tech Stack

- **Arquitetura:** MVVM com Clean Architecture
- **Roteamento:** `go_router` (com suporte a deeplinks e redirects)
- **Networking:** `dio` (com interceptors para logs e tratamento de erros)
- **Gerenciamento de Estado:** `flutter_riverpod` v2 com code generation
- **Imutabilidade/Models:** `freezed` e `json_serializable`
- **Injeção de Dependência:** Sistema nativo do Riverpod
- **Armazenamento Local:** `flutter_secure_storage` e `shared_preferences`
- **Tratamento de Erros:** `fpdart` (Either pattern)

## 📦 Instalação

1. Instale as dependências:
```bash
flutter pub get
```

2. Gere os arquivos de código:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Execute a aplicação:
```bash
flutter run
```

## 🔧 Configuração

### Variáveis de Ambiente

Configure a URL base da API através de variáveis de ambiente:

```bash
flutter run --dart-define=BASE_URL=https://api.example.com
```

Ou edite diretamente em `lib/core/constants/app_constants.dart`.

## 📝 Estrutura de Features

Cada feature segue o padrão MVVM:

- **Data Layer:** DataSources (remoto e local), Models, Repositories (implementação)
- **Domain Layer:** Entities, Repositories (interfaces)
- **Presentation Layer:** Views, ViewModels, Widgets, Providers

## 🎯 Princípios Aplicados

- **SOLID:** Todos os princípios são rigorosamente aplicados
- **Separation of Concerns:** Separação clara entre camadas
- **Dependency Inversion:** Dependências apontam para abstrações
- **Single Responsibility:** Cada classe tem uma única responsabilidade
- **Open/Closed:** Aberto para extensão, fechado para modificação

## 🚀 Próximos Passos

1. Implementar testes unitários e de integração
2. Adicionar mais features seguindo o mesmo padrão
3. Implementar interceptors de autenticação no Dio
4. Adicionar tratamento de refresh token
5. Implementar cache de dados

## 📄 Licença

Este projeto é privado.
