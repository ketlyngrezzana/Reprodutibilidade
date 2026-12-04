Metadados - Anuros do Parque Nacional do Iguaçu

A planilha tem 462 registros de sapos, rãs e pererecas (os anuros), tanto adultos quanto girinos. Eles foram coletados em 4 viagens de campo, de novembro de 2025 a julho de 2026, em três cidades do Paraná: Céu Azul, Foz do Iguaçu e Serranópolis do Iguaçu.

Cada linha da planilha é um animal. Cada coluna é uma informação sobre esse animal ou sobre a água do lugar onde ele estava.

Os dados estão em três arquivos:

- dados_brutos.xlsx (na pasta dados/dados_brutos): a planilha original, do jeito que foi preenchida no campo.

- dados_brutos.csv: a mesma planilha original, salva em formato CSV.

- dados_processados.csv (na pasta dados/dados_processados): os dados já organizados, que serão usados nas análises.
  
## Informações da coleta
As colunas dizem qual é o animal, quando e onde ele foi coletado. Entre parênteses está o nome que a coluna tinha na planilha original.

- identificacao: o código de cada animal. É um número seguido das iniciais da espécie. Exemplo: 1BF é o animal número 1, da espécie Boana faber. (Identificação)

- data_coleta: o dia em que o animal foi coletado. Exemplo: 23/11/2025. (Data)

- horario_coleta: a hora da coleta, em horas e minutos. (Hora)

- municipio: a cidade onde o animal foi coletado. Pode ser Céu Azul, Foz do Iguaçu ou Serranópolis do Iguaçu. (Município)

- latitude_graus: a latitude do ponto. Está em graus, minutos e segundos. (Coordenadas)

- longitude_graus: a longitude do ponto. Também está em graus, minutos e segundos. (Coordenadas)

- sitio: o lugar exato dentro da cidade, como uma parcela, uma trilha ou um ponto. (Parcela)

- especie: o nome científico da espécie. Girinos que ainda não foram identificados aparecem só como "Girino". (Espécie)

- habitat: o tipo de ambiente onde o animal estava. Pode ser um brejo, córrego, floresta, lagoa, poça temporária, riacho ou terrestre. (Parcela)

- microhabitat: o ponto exato onde o animal estava. Pode ser vegetação semiaquática, serrapilheira, solo, coluna d'água (dentro da água), vegetação herbácea (plantas baixas) ou vegetação arbórea (árvores). (Microhabitat)

Campanha e triagem

Campanha é o nome de cada viagem de campo. Triagem é quando as amostras são separadas e analisadas em campo.

- triagem: o dia em que as amostras do animal foram separadas em campo. (Data de triagem das amostras)

- campanha: o número da viagem de campo, de 1 a 4. (Campanha)

- data_inicial: o primeiro dia da campanha. (Campanha)

- data_final: o último dia da campanha. (Campanha)

As datas de cada campanha foram estas:

- Campanha 1: de 22/11/2025 a 30/11/2025.

- Campanha 2: de 24/01/2026 a 02/02/2026.

- Campanha 3: de 07/03/2026 a 16/03/2026.

- Campanha 4: de 18/07/2026 a 26/07/2026.
  
## Parâmetros da água
Os valores foram medidos na água do lugar da coleta. Por isso, animais coletados no mesmo lugar e no mesmo dia têm os mesmos valores. 

- oxigenio_total_ mg_L: a demanda química de oxigênio (COD). Mostra quanto oxigênio é gasto para quebrar a matéria orgânica e outras substâncias da água. Unidade: mg/L. (COD mg/L)

- carbono_organico_total_ mg_L: o carbono orgânico total (TOC). Mostra quanta matéria orgânica, como restos de plantas e animais, está dissolvida na água. Unidade: mg/L. (TOC mg/L)

- solidos_totais_dissolvidos_ppm: os sólidos totais dissolvidos (TDS). Mostra quanto sal e mineral está dissolvido na água. Unidade: ppm (partes por milhão). (TDS (sólidos totais dissolvidos em ppm))

- UV275_au_cm: quanto a água absorve de luz ultravioleta (UV) no comprimento de onda de 275 nm. Quanto maior o valor, mais matéria orgânica tem na água. Unidade: au/cm. (UV275 au/cm)

- Condutividadeeletricaus_cm: a condutividade elétrica (EC), ou seja, o quanto a água conduz eletricidade. Água com mais sais conduz mais. Unidade: µS/cm. (EC us/cm)

- Temperatura_graus: a temperatura da água. Unidade: °C. Vai de 18,6 a 32,3. (T (ºC))

- pH: mostra se a água é ácida ou alcalina. Abaixo de 7, a água é ácida. (pH)

- Condutividade_µS_cm: também mede a condutividade da água. Unidade: µS/cm. (Condutividade µS/cm)

## Observações
- No arquivo CSV, as colunas são separadas por ponto e vírgula (;).

- Os parâmetros da água estão vazios ou com - em alguns registros, quando a água não foi medida. Quer dizer que o animal não estava próximo de algum corpo d'água. 

- Alguns registros ainda aparecem como "Girino", "Rhinella - identificar" ou "Rhinella???". Falta confirmar a identificação. 
