# CLAUDE.md

Este arquivo fornece orientações para o Claude Code (claude.ai/code) ao trabalhar com o código neste repositório.

## Comandos de Build e Teste

```bash
# Build
xcodebuild build -project Livvi.xcodeproj -scheme Livvi -destination 'platform=iOS Simulator,name=iPhone 16'

# Rodar todos os testes
xcodebuild test -project Livvi.xcodeproj -scheme Livvi -destination 'platform=iOS Simulator,name=iPhone 16'

# Rodar um teste específico (Swift Testing)
xcodebuild test -project Livvi.xcodeproj -scheme Livvi -destination 'platform=iOS Simulator,name=iPhone 16' -only-testing:LivviTests/LivviTests/testName
```

## Arquitetura

Clean Architecture com MVVM na camada de Presentation, dividida em três camadas:

**Presentation → Domain → Data**

- **Presentation/**: Views SwiftUI + ViewModels. As features são organizadas em subpastas (ex: `SignUp/`). Cada pasta de feature contém a View, o ViewModel e uma subpasta `Components/` para UI específica da feature.
  - `Navigation/` contém `RootView.swift` (raiz de roteamento) e `AppRoute.swift` (enum de rotas).
  - `Shared/` contém componentes e estilos reutilizáveis (design system).
- **Domain/**: Lógica de negócio pura — sem dependências de frameworks externos. Contém `Entities/` (modelos principais), `Repositories/` (interfaces de protocolo) e `UseCases/`.
- **Data/**: Implementa os protocolos de repositório do Domain. Contém `DTOs/`, `Mappers/` (DTO ↔ Entity) e `Repositories/` (implementações concretas).

**Injeção de dependências** é configurada através do `DependencyContainer.swift` na raiz do app.

**`AppState`** (`AppState.swift`) é o estado global do app, instanciado em `LivviApp` e injetado via `.environment(appState)`. Armazena a `UserSession` do usuário autenticado. Acesse nas Views com `@Environment(AppState.self) private var appState`. Campos de `UserSession`: `userId`, `email`, `displayName`, `accessToken`. Métodos: `setSession(_:)` ao autenticar, `clearSession()` ao fazer logout. `isAuthenticated` indica se há sessão ativa.

**Entry point**: `LivviApp.swift` → `SignUpView` é a tela inicial atual.

**Testes**: Testes unitários usam o framework Swift Testing (macros `@Test`) em `LivviTests/`. Testes de UI usam XCTest em `LivviUITests/`.

## Estrutura do Projeto

```
Livvi/
├── LivviApp.swift                        # Entry point do app
├── DependencyContainer.swift             # Injeção de dependências
├── AppState.swift                        # Estado global (sessão do usuário)
├── Localizable.xcstrings                 # String Catalog (pt-BR e en-US)
├── Presentation/
│   ├── Navigation/
│   │   ├── RootView.swift               # View raiz / roteamento
│   │   └── AppRoute.swift               # Enum de rotas
│   ├── <Feature>/                        # Uma pasta por feature
│   │   ├── <Feature>View.swift
│   │   ├── <Feature>ViewModel.swift
│   │   └── Components/                  # Componentes exclusivos da feature
│   └── Shared/
│       ├── Components/                  # Componentes reutilizáveis
│       └── Styles/                      # Design system (cores, fontes, etc.)
├── Extensions/
│   └── View.swift                       # Extensões para View
├── Domain/
│   ├── Entities/                        # Modelos de domínio
│   ├── Repositories/                    # Protocolos de repositório
│   └── UseCases/                        # Casos de uso
└── Data/
    ├── DTOs/                            # Modelos de resposta da API
    ├── Mappers/                         # Conversão DTO ↔ Entity
    └── Repositories/                    # Implementações concretas dos protocolos

LivviTests/                              # Testes unitários (Swift Testing)
LivviUITests/                            # Testes de UI (XCTest)
```

## Gerenciamento de Estado

| Ferramenta | Uso |
|---|---|
| `@State` | Estado local e privado da View |
| `@Binding` | Estado passado do pai para o filho |
| `@Environment` | Dependências e valores do ambiente SwiftUI |
| `@Observable` | ViewModels — substitui `ObservableObject` |
| `@Query` | Consultas ao SwiftData (se aplicável) |

## Convenções de Código

### Nomenclatura

| Tipo | Convenção | Exemplo |
|---|---|---|
| View | `NomeView` | `ProductListView` |
| ViewModel | `NomeViewModel` | `ProductListViewModel` |
| UseCase | `VerbNomeUseCase` | `FetchProductsUseCase` |
| Repository Protocol | `NomeRepositoryProtocol` | `ProductRepositoryProtocol` |
| Repository Impl | `NomeRepository` | `ProductRepository` |
| DTO | `NomeDTO` | `ProductDTO` |
| Mapper | `NomeMapper` (enum) | `ProductMapper` |
| Entity | substantivo simples | `Product` |
| Rota | case no `AppRoute` | `.productDetail(id:)` |
| Router | `AppRouter` | _(singleton via `@Environment`)_ |

## Testes

- **Domain:** testar Use Cases com mocks dos Repository Protocols — sem I/O real
- **Data:** testar Mappers (unitários puros) e Repositories com dependências mockadas
- **Presentation:** testar ViewModels com Use Cases mockados
- Mocks ficam em `Tests/Mocks/` e implementam os protocols do `Domain`
- Nomenclatura: `test_quandoCondicao_entaoResultadoEsperado()`
- UITests apenas para fluxos críticos de navegação

## Internacionalização (i18n)

- O app usa **String Catalog** (`Localizable.xcstrings`) com idiomas **en** (source) e **pt-BR**
- Todas as strings visíveis ao usuário devem ser localizadas usando `String(localized: "chave")` em código Swift ou `Text("chave")` em SwiftUI (que resolve automaticamente)
- Chaves seguem o padrão `feature.campo` (ex: `signup.firstName`, `signup.button`)
- Ao adicionar novas strings, incluir traduções para ambos os idiomas no `Localizable.xcstrings`

## Notas para o Claude Code

- **Nunca** importar `UIKit`, `SwiftData` ou qualquer framework externo na camada `Domain`
- **Nunca** acessar `DependencyContainer.shared` dentro de Views ou ViewModels — somente no entry point e no `RootView`
- **Nunca** injetar `AppRouter` em ViewModels — navegação é responsabilidade da View
- Ao adicionar um novo destino de navegação, declarar o case em `AppRoute` e adicionar o `navigationDestination` correspondente no `RootView`
- Ao criar uma nova feature, criar os arquivos em todas as camadas necessárias: Entity → Protocol → UseCase → DTO → Mapper → Repository → ViewModel → View → AppRoute
- Ao criar um novo Use Case, criar também o mock correspondente em `Tests/Mocks/`
- Ao criar um novo DTO, criar o Mapper e o teste unitário do Mapper junto
- ViewModels devem ser sempre `@MainActor` e `@Observable`
- Usar `async/await` e structured concurrency — evitar `DispatchQueue` e `Combine` salvo casos específicos
- Evitar force unwrap (`!`) — tratar erros explicitamente com `throws` ou `Result`
- Perguntar antes de adicionar novas dependências SPM
- Ao adicionar texto visível ao usuário, sempre localizar em `Localizable.xcstrings` com traduções en e pt-BR
