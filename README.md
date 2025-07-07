Aluno: Lucas Sola Garcia de Campos

Email: lsolagc0@gmail.com

# Setlist Live

Este é um projeto desenvolvido como parte do curso de Ruby on Rails. O objetivo é aplicar os conceitos aprendidos em aula para criar uma aplicação web funcional, bem estruturada e com boas práticas de desenvolvimento.

O projeto oferece uma maneira simples de um artista cadastrar seus próximos shows, apresentar a lista de músicas preparadas para cada show cadastrado, e um meio do público solicitar músicas antes e durante o show.

## 📦 Tecnologias Utilizadas

- [Ruby](https://www.ruby-lang.org/pt/) 3.4.x
- [Ruby on Rails](https://rubyonrails.org/) 8.0.x
- [PostgreSQL](https://www.postgresql.org/)

## 🚀 Como rodar o projeto localmente

```bash
# Clone o repositório
git clone git@github.com:lsolagc/setlistlive.git
cd setlistlive

# abra o VSCode
# Inicie o projeto dentro do dev container
# Crie o banco de dados, execute as migrações e rode rails db:seed para povoar o banco com dados básicos
```

## ✅ Funcionalidades implementadas

Descreva aqui as principais funcionalidades da sua aplicação. Por exemplo:

- Cadastro e login de usuários com autenticação
- CRUD de shows (eventos) e pedidos

## 🧠 Conceitos aplicados

Abaixo estão os conceitos aprendidos em aula e aplicados neste projeto, junto com a justificativa de sua utilização:

### 1. **Service Objects**

Utilizados para encapsular regras de negócio complexas fora dos models e controllers, mantendo o código mais limpo e testável.

O projeto possui três service objects:
- um para cuidar da lógica necessária para adicionar pedidos de música a um evento
- um para adicionar uma música a um artista
- um para remover uma música de um artista

### 2. **Namespaces**

Utilizado para deixar o usuário dentro do namespace Admin. Isso permitiria a adição de funcionalidades compartilhadas entre classes desse namespace, além de também permitir layouts específicos para telas de um eventual painel administrativo.

### 3. **Design Patterns - Decorators**

Aplicados para organizar melhor o código em casos de exibição mais complexa. 

Escolhi usar Decorators para centralizar a lógica necessária para exibir determinadas informações dos eventos.

### 4. **Query Objects**

Ao invés de criar uma classe específica para isso, utilizei o `scope` do Rails para prepara uma query que busca os próximos eventos, de modo a evitar ter que escrever a query por extenso todas as vezes que precisei utilizá-la.

### 5. **Ferramentas que ajudam a detectar problemas**

O Rails configura o Rubocop automaticamente de acordo com uma série de preferências pré-definidas. Desativei uma dessas regras, a `Layout/SpaceInsideArrayLiteralBrackets`, simplesmente por não achar ela muito valiosa.

As demais regras foram úteis para padronizar o estilo do código, uma vez que elas adicionaram newline's faltantes a arquivos, removeram espaços em branco, entre outros usos.
