# Livvi - Teste técnico Desenvolvedor Mobile Sênior.

Livvi é um app desenvolvido como teste técnico para a vaga de **Desenvolvedor Mobile Sênior.**

Livvi é um aplicativo iOS desenvolvido em SwiftUI, seguindo princípios de Clean Architecture e MVVM, projetado para ser escalável e preparado para recursos avançados como offline first, cache e uma robusta camada de regras de negócio.

## Tecnologias Utilizadas

- **Linguagem**: Swift 6
- **Framework UI**: SwiftUI
- **IDE**: Xcode
- **Arquitetura**: Clean Architecture + MVVM
- **Gerenciamento de Estado**: @Observable, @Environment
- **Injeção de Dependências**: DependencyContainer customizado
- **Testes Unitários**: Swift Testing
- **Testes de UI**: XCTest (Não implementados)
- **Internacionalização**: String Catalog (pt-BR e en-US)
- **Build Tool**: Xcodebuild

## Arquitetura

O projeto adota uma **Clean Architecture** adaptada, combinada com **MVVM** na camada de apresentação. Esta abordagem foi escolhida para garantir separação de responsabilidades, testabilidade e escalabilidade, especialmente considerando a expectativa de um app com muita regra de negócio no futuro, incluindo recursos como offline first, cache e sincronização de dados.

### Camadas

- **Presentation**: Views SwiftUI + ViewModels. Organizadas por features (ex: SignUp/, DoorsList/). Usa MVVM para gerenciar estado e lógica de UI.
- **Domain**: Lógica de negócio pura, sem dependências externas. Contém Entities, UseCases e protocolos de Repository.
- **Data**: Implementações concretas dos repositórios, DTOs, Mappers e camadas de rede.

### Decisões de Design

- **Injeção de Dependências**: Centralizada no `DependencyContainer.swift` para facilitar testes e manutenção.
- **Estado Global**: `AppState` gerencia sessão do usuário e estado global, injetado via environment.
- **Navegação**: Baseada em enum `AppRoute` e `RootView` com navigationDestination.
- **Offline First**: Preparado para cache local e sincronização, com repositórios que podem ser adaptados para persistência local.
- **Internacionalização**: Todas as strings visíveis são localizadas via String Catalog.

Esta arquitetura permite fácil expansão para recursos como cache offline, sincronização em background e regras de negócio complexas, mantendo o código modular e testável.

### Pré-requisitos

- macOS
- Xcode 15+ (recomendado Xcode 16)
- iOS Simulator ou dispositivo físico

## Testes

O projeto prioriza testes automatizados, com foco especial em **testes de unidade** para garantir qualidade e refatorabilidade do código.

### Estratégia de Testes

- **Testes Unitários**: Usam Swift Testing (@Test) para testar UseCases, Mappers, ViewModels e outras lógicas puras.
- **Mocks**: Implementados em `LivviTests/Mocks/` para isolar dependências externas.
- **Cobertura**: Domain e Data têm alta cobertura; Presentation testa ViewModels com UseCases mockados.
- **Testes de UI**: XCTest para fluxos críticos de navegação. (Não implementado)

## Uso de IA

Este projeto foi desenvolvido com abordagem híbrida humano + IA:

- IA utilizada: Claude, integrado ao Xcode via plugin de codificação assistida.
- O arquivo `CLAUDE.md` foi a base de contextualização para a IA, descrevendo arquitetura, padrões, e decisões de projeto.
- A IA auxiliou na geração de código, sugestões e refatorações rápidas.
- Eu revisei, validei e complementei manualmente o código gerado pela IA, especialmente para funcionalidades core, regras de negócio, arquitetura e design.
- Essa abordagem garante velocidade inicial e manutenção de qualidade via supervisão humana e testes automatizados.
