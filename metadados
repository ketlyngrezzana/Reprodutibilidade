# Metadados - Anuros do Parque Nacional do Iguaçu
## Sobre os dados: dados_processados_csv
A planilha tem 462 registros de anuros (adultos e girinos) coletados em 4 campanhas de campo, entre novembro de 2025 e julho de 2026, nos municípios de Céu Azul, Foz do Iguaçu e Serranópolis do Iguaçu (PR). Cada linha é um animal coletado e cada coluna é uma informação sobre ele ou sobre a água do local.

| Arquivo | O que é |
| undefined | undefined |
| dados/dados_brutos/dados_brutos.xlsx | Planilha original de campo |
| dados/dados_brutos/dados_brutos.csv | A mesma planilha em CSV |
| dados/dados_processados/dados_processados.csv | Dados organizados, para ser usado nas análises  |
## Informações da coleta


| Coluna | O que significa | Formato / exemplo | Nome na planilha bruta |
| undefined | undefined | undefined | undefined |
| identificacao | Código de cada animal: número + iniciais da espécie | Texto, ex.: 1BF (*Boana faber*) | Identificação |
| data_coleta | Dia em que o animal foi coletado | dd/mm/aaaa, ex.: 23/11/2025 | Data |
| horario_coleta | Hora da coleta | hh:mm, ex.: 21:00 | Hora |
| municipio | Município da coleta | Céu Azul, Foz do Iguaçu ou Serranópolis do Iguaçu | Município |
| latitude_graus | Latitude do ponto | Graus, minutos e segundos, ex.: S 25 27' 17'' | Coordenadas |
| longitude_graus | Longitude do ponto | Graus, minutos e segundos, ex.: W 54 3' 33'' | Coordenadas |
| sitio | Parcela, trilha ou ponto dentro do município | Texto, ex.: Parcela 2, Poço Preto (14 locais) | Parcela |
| especie | Nome científico da espécie | Texto, ex.: *Scinax fuscovarius*; girinos sem identificação aparecem como "Girino" | Espécie |
| habitat | Tipo de ambiente | Brejo, Córrego, Floresta, Lagoa, Poça temporária, Riacho ou Terrestre | Parcela |
| microhabitat | Onde exatamente o animal estava | Vegetação semiaquática, Serrapilheira, Solo, Coluna d'água, Vegetação herbácea ou arbórea | Microhabitat |
As colunas latitude_graus e longitude_graus vieram da coluna única "Coordenadas" da planilha bruta. A coluna habitat foi separada da coluna "Parcela" (ex.: "Brejo - Parcela 2" virou habitat = Brejo e sitio = Parcela 2).
## Campanha e triagem


| Coluna | O que significa | Formato / exemplo | Nome na planilha bruta |
| undefined | undefined | undefined | undefined |
| triagem | Dia em que as amostras do animal foram triadas em campo | dd/mm/aaaa, ex.: 24/11/2025 | Data de triagem das amostras |
| campanha | Número da campanha de campo | Número de 1 a 4 | Campanha |
| data_inicial | Primeiro dia da campanha | dd/mm/aaaa | Campanha |
| data_final | Último dia da campanha | dd/mm/aaaa | Campanha |


| Campanha | Início | Fim |
| undefined | undefined | undefined |
| 1 | 22/11/2025 | 30/11/2025 |
| 2 | 24/01/2026 | 02/02/2026 |
| 3 | 07/03/2026 | 16/03/2026 |
| 4 | 18/07/2026 | 26/07/2026 |
## Parâmetros da água
Foram medidos na água do ponto de coleta, por isso animais do mesmo ponto e dia têm os mesmos valores.

| Coluna | O que significa | Unidade | Valores (mín. – máx.) | Nome na planilha bruta |
| undefined | undefined | undefined | undefined | undefined |
| oxigenio_total_ mg_L | Demanda química de oxigênio (COD): quanto oxigênio é gasto para oxidar a matéria na água | mg/L | 0,09 – 28,7 | COD mg/L |
| carbono_organico_total_ mg_L | Carbono orgânico total (TOC): quantidade de matéria orgânica dissolvida | mg/L | 0,13 – 41,0 | TOC mg/L |
| solidos_totais_dissolvidos_ppm | Sólidos totais dissolvidos (TDS): sais e minerais dissolvidos | ppm | 0 – 58 | TDS (sólidos totais dissolvidos em ppm) |
| UV275_au_cm | Absorbância de luz UV em 275 nm, indica matéria orgânica na água | au/cm | 0,002 – 19,0 | UV275 au/cm |
| condutividade_eletrica_us_cm | Condutividade elétrica (EC) | µS/cm | 0 – 99 | EC us/cm |
| temperatura_graus | Temperatura da água | °C | 18,6 – 32,3 | T (ºC) |
| pH | Acidez da água (abaixo de 7 = ácida) | sem unidade | 5,61 – 7,66 | pH |
| condutividade_µS_cm | Condutividade (diferença em relação à EC a confirmar) | µS/cm | 5 – 142 | Condutividade µS/cm |
No arquivo processado, os decimais usam ponto (ex.: 5.96).
## Observações:
- Separador: o arquivo CSV usa ponto e vírgula (;).

- Dados faltantes: microhabitat está vazio em 342 dos 462 registros, falta preencher. Os parâmetros da água estão vazios ou com "-" em cerca de 20 registros. Não houve medição, pois, os individuos não estavam próximos da água.

- Linhas vazias: o CSV tem 530 linhas em branco no final, que devem ser removidas antes das análises.

- Espécies pendentes: alguns registros ainda estão como "Girino", "Rhinella - identificar" ou "Rhinella???". Falta confirmar a identificação da espécie.
