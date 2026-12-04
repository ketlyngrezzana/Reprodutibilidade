# Reprodutibilidade

## Repositório da disciplina de reprodutibilidade em ciência. Aqui estão os dados de anuros (adultos e girinos) coletados no Parque Nacional do Iguaçu e o script que usei em aula.

## Sobre os dados

Os dados vêm de quatro campanhas de campo, feitas entre novembro de 2025 e julho de 2026 em três módulos RAPELD do Parque Nacional do Iguaçu: Céu Azul, Foz do Iguaçu e Serranópolis do Iguaçu (PR). Há uma linha por indivíduo coletado na planilha. Para cada um estão registrados a espécie, o local, a data e o horário da coleta, o tipo de hábitat e os parâmetros físico-químicos da água (pH, temperatura, condutividade, entre outros).

Para o diagnóstico dos patógenos, coletamos dois tipos de amostra de cada indivíduo:

- Ranavírus: tecido hepático (fígado), com carga viral expressa em cópias virais por nanograma de DNA.
- Batrachochytrium dendrobatidis (Bd): swab da pele, com carga fúngica expressa em equivalentes genômicos (GE) por amostra.

- Depois da extração de DNA, a qPCR mostra se cada patógeno está presente ou ausente e qual é a carga de infecção. Com esses resultados, calculamos a prevalência e a intensidade da infecção.

- O próximo passo é escrever um script de análise para descrever os padrões de infecção. A ideia é saber se algumas espécies são mais afetadas que outras e se variáveis dos hospedeiros e do ambiente estão associadas à presença e à carga dos patógenos. Entre os hospedeiros, vamos olhar tamanho corporal, massa, modo de vida e modo reprodutivo. Entre as do ambiente, tipo de hábitat e parâmetros da água.

## Sobre as pastas

- dados/dados_brutos: planilha original de campo (xlsx e csv)
- dados/dados_processados: dados já organizados
- script: script com anotações de aula

## Observações

- Os arquivos csv são separados por ponto e vírgula (;)
- Algumas espécies de girinos ainda não foram identificadas
