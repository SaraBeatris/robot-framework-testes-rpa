# Robot Framework: Automação de Testes e RPA

Exemplos práticos do capítulo **"Robot Framework: Automação de Testes e RPA"**, escrito por **Sara Beatriz Bento** para o e-book da disciplina *Qualidade e Testes de Software* do curso de Desenvolvimento de Software Multiplataforma (DSM) da **Fatec Araras**.

O [Robot Framework](https://robotframework.org) é um framework de automação open source, em Python, orientado a palavras-chave (*keyword-driven*). Com a mesma sintaxe ele serve para **testes automatizados** e para **RPA (Robotic Process Automation)**, e é isso que este repositório mostra.

## O que tem aqui

| Pasta / arquivo | O que demonstra |
|---|---|
| `testes/login.robot` | Teste web com SeleniumLibrary (login válido e inválido) |
| `testes/login_data_driven.robot` | Teste orientado a dados com `Test Template` |
| `testes/api.robot` | Teste de API REST com RequestsLibrary |
| `rpa/relatorio_pedidos.robot` | Robô de RPA que lê um arquivo CSV de pedidos e gera um relatório em PDF |
| `.github/workflows/robot.yml` | Execução automática dos testes no GitHub Actions a cada push |

Os testes usam serviços públicos de demonstração ([The Internet](https://the-internet.herokuapp.com) e [JSONPlaceholder](https://jsonplaceholder.typicode.com)), então rodam sem nenhuma configuração. O robô de RPA roda 100% offline.

## Como rodar

Pré-requisitos: Python 3.10+ e Google Chrome (para os testes web).

```bash
# 1. Criar e ativar um ambiente virtual
python -m venv .venv
.venv\Scripts\activate          # Windows
# source .venv/bin/activate     # Linux / macOS

# 2. Instalar as dependências dos testes
pip install -r requirements.txt

# 3. Rodar todos os testes
robot --outputdir resultados testes/

# Rodar só os testes marcados como "smoke"
robot --include smoke --outputdir resultados testes/

# Rodar só os testes de API
robot --include api --outputdir resultados testes/
```

Para o robô de RPA:

```bash
pip install -r requirements-rpa.txt
robot --outputdir resultados rpa/
```

O PDF gerado fica em `resultados/relatorio_pedidos.pdf`.

> Para ver o navegador abrindo durante os testes web, troque `headlesschrome` por `chrome`:
> `robot --variable BROWSER:chrome testes/login.robot`

## Relatórios

Toda execução gera automaticamente na pasta `resultados/`:

- **report.html**: visão geral com aprovados/reprovados, estatísticas por tag e tempo de execução
- **log.html**: passo a passo de cada palavra-chave, com erros e capturas de tela
- **output.xml**: resultado estruturado para outras ferramentas

No GitHub, os relatórios de cada execução ficam disponíveis na aba **Actions**, como artefato `relatorio-robot`.

## Referências

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/)
- [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests)
- [RPA Framework](https://rpaframework.org)

---

Fatec Araras "Antônio Brambilla" · Desenvolvimento de Software Multiplataforma
