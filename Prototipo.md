Essa arquitetura pode ser implementada de forma profissional seguindo **DDD (Domain Driven Design)**, **Clean Architecture** e **Laravel 12 + Flutter** (ou React Native). A modelagem abaixo foi pensada para suportar desde uma pequena lanchonete até um Restaurante Universitário (RU) com milhares de refeições por dia.

---

# Modelo de Banco de Dados (SQL)

## Visão Geral

```text
USUÁRIOS
     │
     ├──────────────┐
     │              │
CLIENTES       FUNCIONÁRIOS
     │
     │
COMANDAS
     │
     ├──────────────┐
     │              │
ITENS         PAGAMENTOS
     │
PRODUTOS
     │
     ├──────────────┐
     │              │
CATEGORIAS     RECEITAS
                    │
             INGREDIENTES
                    │
                ESTOQUE
```

---

# Tabelas

## usuarios

```sql
id
nome
email
senha
perfil
ativo
ultimo_login
created_at
updated_at
```

---

## perfis

```sql
id
nome

Administrador
Caixa
Garçom
Cozinha
Gerente
```

---

## clientes

```sql
id
nome
cpf
matricula
telefone
email
tipo

Aluno
Servidor
Visitante

ativo
```

---

## categorias

```sql
id
nome
cor
icone
ordem
```

---

## produtos

```sql
id
categoria_id
nome
descricao
codigo
codigo_barras

preco

custo

tempo_preparo

imagem

ativo

created_at
```

---

## ingredientes

```sql
id
nome
unidade

grama
quilo
litro
ml
unidade

estoque_minimo
```

---

## receitas

Tabela pivô.

```sql
produto_id

ingrediente_id

quantidade
```

---

## estoque

```sql
id

ingrediente_id

quantidade

ultima_movimentacao
```

---

## comandas

```sql
id

numero

cliente_id

usuario_id

mesa

status

Aberta
Preparando
Fechada
Cancelada

valor_total

desconto

acrescimo

observacao

aberta_em

fechada_em
```

---

## itens_comanda

```sql
id

comanda_id

produto_id

quantidade

preco

subtotal

status

Pendente

Preparando

Pronto

Entregue

Cancelado

observacao
```

---

## pagamentos

```sql
id

comanda_id

forma_pagamento

PIX

Cartão

Dinheiro

Convênio

valor

autorizacao

pago_em
```

---

## movimentacoes_estoque

```sql
id

ingrediente_id

tipo

Entrada

Saída

Ajuste

quantidade

usuario_id

created_at
```

---

## auditoria

```sql
id

usuario_id

acao

tabela

registro

dados_anteriores

dados_novos

ip

created_at
```

---

# Índices

```sql
INDEX idx_produto_nome

INDEX idx_comanda_status

INDEX idx_cliente_matricula

INDEX idx_item_status

INDEX idx_pagamento_data

INDEX idx_produto_categoria

INDEX idx_usuario_email
```

---

# Diagrama UML

```text
                 +----------------+
                 |    Usuario     |
                 +----------------+
                 | id             |
                 | nome           |
                 | email          |
                 +----------------+
                         |
                         |
                         |
             1           | N
                         |
                 +----------------+
                 |   Comanda      |
                 +----------------+
                 | id             |
                 | numero         |
                 | status         |
                 | valor_total    |
                 +----------------+
                    |         |
              1     |         |1
                    |         |
                   N          N
            +-----------+   +------------+
            | Item      |   | Pagamento  |
            +-----------+   +------------+
            | quantidade|   | valor      |
            | subtotal  |   | forma      |
            +-----------+   +------------+
                  |
                  |
                  |N
                  |
                  |1
           +---------------+
           | Produto       |
           +---------------+
           | nome          |
           | preco         |
           +---------------+
                  |
                  |
                 N|1
                  |
           +---------------+
           | Categoria     |
           +---------------+
```

---

# Organização das Telas

## Login

```text
+--------------------------------+

      LOGO DA UNIVERSIDADE

Email

____________________

Senha

____________________

( Entrar )

Esqueci minha senha

+--------------------------------+
```

---

## Dashboard

```text
+--------------------------------------------------+

☰

Boa tarde, João

──────────────────────────────

Comandas abertas

24

Pedidos na cozinha

9

Faturamento

R$ 12.430

──────────────────────────────

[ Nova Comanda ]

[ Produtos ]

[ Clientes ]

[ Caixa ]

[ Relatórios ]

+--------------------------------------------------+
```

---

# Tela de Comandas

```text
+---------------------------------------------------+

Pesquisar cliente

[______________]

Mesa

[ 12 ]

Cliente

Carlos Silva

──────────────────────────────

+ Coca-Cola

+ X-Burguer

+ Batata

──────────────────────────────

Itens

2x Coca

1x X-Burguer

1x Batata

──────────────────────────────

Total

R$ 84,90

[ Enviar Cozinha ]

[ Fechar ]

+---------------------------------------------------+
```

---

# Tela Produtos

```text
Categorias

[ Lanches ]

[ Bebidas ]

[ Sobremesas ]

────────────────────────────

🍔 X-Burguer

R$ 22,00

Disponível

──────────────

🥤 Coca-Cola

R$ 8,00

Disponível

──────────────

🍟 Batata

R$ 18,00

Disponível

──────────────
```

---

# Tela da Cozinha (KDS)

```text
+------------------------------------------------+

PEDIDO #124

Mesa 12

Carlos Silva

--------------------------------

2 X-Burguer

1 Batata

Tempo

08:34

[ Preparando ]

--------------------------------

PEDIDO #125

Mesa 04

Servidor

--------------------------------

1 Marmita

1 Suco

[ Pronto ]

+------------------------------------------------+
```

---

# Tela do Caixa

```text
Mesa 12

Cliente

Carlos Silva

──────────────────────

Subtotal

84,90

Desconto

5,00

Total

79,90

──────────────────────

Forma

( ) PIX

( ) Cartão

( ) Dinheiro

( ) Convênio

──────────────────────

[ Finalizar ]

[ Imprimir ]

+------------------------------------------------+
```

---

# Arquitetura de Pastas (Laravel)

```text
app/

    Domain/

        Cliente/

        Produto/

        Comanda/

        Pagamento/

        Estoque/

    Application/

        DTO

        Services

        UseCases

    Infrastructure/

        Repository

        Queue

        Cache

        Notifications

    Http/

        Controllers

        Middleware

        Requests

```

---

# Arquitetura Flutter

```text
lib/

    core/

    shared/

    features/

        login/

        dashboard/

        produtos/

        clientes/

        comandas/

        cozinha/

        caixa/

        estoque/

        relatorios/

    widgets/

    services/

    repositories/

```

## Evolução para um ecossistema completo

Essa modelagem permite expandir o sistema para uma plataforma institucional com recursos avançados sem necessidade de reestruturação do banco de dados, incluindo:

* **Aplicativo do cliente** para pedidos antecipados e acompanhamento da comanda.
* **Painel web administrativo** para gestão operacional e financeira.
* **Sistema KDS** (Kitchen Display System) para cozinha e bar.
* **Autoatendimento (totem)** integrado ao mesmo backend.
* **Integração com balanças, impressoras térmicas, leitores de código de barras e QR Code**.
* **API pública** para integração com ERPs e sistemas acadêmicos.
* **Módulo de BI** com indicadores de vendas, desperdício, giro de estoque e desempenho operacional.
* **Suporte multiempresa e multicampus**, permitindo que uma única instalação gerencie diversos restaurantes universitários, cantinas ou eventos institucionais de forma isolada e segura.

Essa arquitetura foi concebida para oferecer alta escalabilidade, baixo acoplamento entre módulos e facilidade de manutenção, mantendo compatibilidade com ambientes que exigem alta disponibilidade e auditoria, como universidades federais e órgãos públicos.

