# Sprint 4 — Clickjacking e Shellshock (SEED Labs)

**Instituição:** Universidade Federal de Uberlândia
**Curso:** Bacharelado em Cibersegurança
**Módulo 3:** Segurança Web — 2026/2
**Professores:** Amanda Rosa Ferreira Jorge; Kil Jin Brandini Park; Igor Sousa Peretta
**Integrantes:** Gustavo Henrique Pereira Martins (12611CBS200) e Sávio César Nogueira Santos (12611CBS213)
**Versão avaliada:** branch `main`

## Conteúdo

- `Relatorio_Avaliativo_Sprint_4_2026.pdf` — relatório oficial da dupla (39 p.).
- `apresentacao/Apresentacao_Sprint_4_2026.pdf` — slides da apresentação oral (6 p.).
- `figuras/` — as 24 figuras citadas no relatório, separadas por tema.
- `scripts/` — scripts e pacotes de evidência da Sprint 4.
- `README.md` — este arquivo.

## Estrutura

```text
.
├── Relatorio_Avaliativo_Sprint_4_2026.pdf
├── apresentacao/
│   └── Apresentacao_Sprint_4_2026.pdf
├── figuras/
│   ├── clickjacking/   (13 imagens)
│   └── shellshock/     (11 imagens)
└── scripts/            (scripts de evidência)
```

## Como ler

O PDF é o documento principal: ele reúne as execuções dos dois integrantes e
identifica a origem de cada evidência. As figuras citadas no texto estão em
`figuras/clickjacking/` (Figuras 1–13) e `figuras/shellshock/` (Figuras 14–24).
Os arquivos de `scripts/` preservam o diff contra o estado original, o
histórico de commits e os pacotes usados na execução (bundle e tar.gz). O
relatório descreve o método, os frames dos PCAPs e o estado observado em cada
task.

## O que foi executado

- **Clickjacking (S1):** Tasks 1–6, com iframe, sobreposição, frame busting
  autoral, `sandbox`, `X-Frame-Options: DENY`, CSP `frame-ancestors 'none'` e
  o comparativo `DENY` × `SAMEORIGIN`.
- **Shellshock (S3):** Tasks 1–5, com quatro objetivos de exploração, shell
  reverso nas portas 9090/9091 e contramedida com `/bin/bash` restaurado.
- **S2:** exercícios conceituais de HTML/CSS, políticas de incorporação e
  classificação de cenários.
- **S4:** matriz comparativa 4 × 9 e plano de defesa em profundidade.
- **S5:** divisão da dupla, código autoral, restauração e apresentação.

## Escopo

Os laboratórios foram executados em ambiente SEED isolado (Docker), na rede
`10.9.0.0/24`, dentro da VM `SEED-Ubuntu20.04`. Não houve acesso à internet,
à rede institucional ou a sistemas de terceiros; todos os dados são fictícios.

## Segurança e limites

- Não há PCAPs, prints brutos, cookies, tokens, senhas ou conteúdo de shadow
  neste repositório.
- As figuras publicadas derivam dos prints brutos e têm tarjas opacas sobre
  os valores sensíveis.
- O segredo do Shellshock não é reproduzido; a Figura 19 está tarjada.
- O material é didático e vale apenas para o ambiente SEED isolado.
