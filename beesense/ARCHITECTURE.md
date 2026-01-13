# Arquitetura do Projeto BeeSense

## 📐 Visão Geral

Este projeto implementa uma arquitetura **MVVM (Model-View-ViewModel)** combinada com princípios de **Clean Architecture**, organizada de forma **Feature-First**.

## 🏛 Camadas da Arquitetura

### 1. Core Layer (`lib/core/`)

Contém funcionalidades compartilhadas por toda a aplicação:

- **constants/**: Constantes globais (URLs, timeouts, chaves de storage)
- **errors/**: Sistema de tratamento de erros usando `Failure` classes
- **network/**: Configuração do Dio com interceptors
- **router/**: Configuração do GoRouter com rotas e redirects
- **theme/**: Temas claro e escuro da aplicação
- **utils/**: Utilitários (Logger, Result extensions)

### 2. Features Layer (`lib/features/`)

Cada feature é auto-contida e segue a estrutura:

```
feature_name/
├── data/              # Camada de Dados
│   ├── datasources/   # Fontes de dados (API, Local Storage)
│   ├── models/        # Modelos de dados (com Freezed)
│   └── repositories/ # Implementação dos repositórios
│
├── domain/            # Camada de Domínio
│   ├── entities/      # Entidades de negócio (com Freezed)
│   └── repositories/ # Interfaces dos repositórios
│
└── presentation/      # Camada de Apresentação
    ├── views/         # Telas (Widgets)
    ├── viewmodels/    # ViewModels (com Riverpod)
    ├── widgets/       # Widgets específicos da feature
    └── providers/     # Providers do Riverpod
```

## 🔄 Fluxo de Dados

```
View → ViewModel → Repository → DataSource → API/Storage
  ↑                                              ↓
  └────────────────── State ←───────────────────┘
```

### Exemplo: Fluxo de Login

1. **View** (`LoginView`): Usuário preenche formulário e clica em "Login"
2. **ViewModel** (`AuthViewModel`): Recebe ação, atualiza estado para `isLoading: true`
3. **Repository** (`AuthRepositoryImpl`): Verifica conectividade, chama DataSource
4. **RemoteDataSource** (`AuthRemoteDataSource`): Faz requisição HTTP via Dio
5. **Response**: Retorna `AuthResponseModel` com user e token
6. **Repository**: Salva token e user no LocalDataSource
7. **ViewModel**: Atualiza estado com `user` e `isAuthenticated: true`
8. **View**: Reage ao estado e navega para Home

## 🎯 Princípios SOLID Aplicados

### Single Responsibility Principle (SRP)
- Cada classe tem uma única responsabilidade
- Exemplo: `AuthRemoteDataSource` apenas faz chamadas HTTP
- Exemplo: `AuthLocalDataSource` apenas gerencia storage local

### Open/Closed Principle (OCP)
- Classes abertas para extensão, fechadas para modificação
- Exemplo: `INetworkInfo` permite diferentes implementações

### Liskov Substitution Principle (LSP)
- Implementações podem substituir interfaces sem quebrar o código
- Exemplo: `AuthRepositoryImpl` implementa `IAuthRepository`

### Interface Segregation Principle (ISP)
- Interfaces específicas ao invés de uma interface genérica
- Exemplo: `IAuthRemoteDataSource` e `IAuthLocalDataSource` separados

### Dependency Inversion Principle (DIP)
- Dependências apontam para abstrações, não implementações
- Exemplo: ViewModel depende de `IAuthRepository`, não de `AuthRepositoryImpl`

## 🔐 Tratamento de Erros

O projeto usa o padrão **Either** do `fpdart`:

```dart
typedef Result<T> = Either<Failure, T>;
```

### Tipos de Failure

- `ServerFailure`: Erros do servidor (500, 400, etc.)
- `NetworkFailure`: Problemas de conectividade
- `CacheFailure`: Erros de armazenamento local
- `ValidationFailure`: Erros de validação
- `UnauthorizedFailure`: Erro 401
- `NotFoundFailure`: Erro 404
- `UnknownFailure`: Erros não categorizados

### Uso

```dart
final result = await repository.login(email: email, password: password);

result.fold(
  (failure) => handleError(failure),
  (user) => handleSuccess(user),
);
```

## 📦 Injeção de Dependências

Usando **Riverpod** com code generation:

```dart
@riverpod
IAuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepositoryImpl(
    ref.watch(authRemoteDataSourceProvider),
    ref.watch(authLocalDataSourceProvider),
    ref.watch(networkInfoProvider),
  );
}
```

## 🧪 Testabilidade

A arquitetura facilita testes:

- **Unit Tests**: Testar ViewModels, Repositories e DataSources isoladamente
- **Widget Tests**: Testar Views com mocks dos ViewModels
- **Integration Tests**: Testar fluxos completos com mocks de API

## 🚀 Adicionando uma Nova Feature

1. Criar estrutura de pastas em `lib/features/nova_feature/`
2. Definir Entity em `domain/entities/`
3. Criar Repository interface em `domain/repositories/`
4. Implementar Models em `data/models/`
5. Implementar DataSources em `data/datasources/`
6. Implementar Repository em `data/repositories/`
7. Criar ViewModel em `presentation/viewmodels/`
8. Criar Providers em `presentation/providers/`
9. Criar Views em `presentation/views/`
10. Adicionar rotas em `core/router/app_router.dart`

## 📚 Boas Práticas

1. **Nunca** fazer chamadas HTTP diretamente na View
2. **Sempre** usar ViewModel para lógica de negócio
3. **Sempre** usar Result para tratamento de erros
4. **Sempre** tipar explicitamente (evitar `dynamic`)
5. **Sempre** usar Freezed para modelos imutáveis
6. **Sempre** separar responsabilidades por camada
