
# Nome: Ketlyn Leticia Garcia Grezzana 
# Data 19/11/2026

# atividade 1 - tabelas de contingencia, media e dp dos anuros coletados em campo

# pacotes
library(dplyr) # pra mexer nos dados (filter, mutate, summarise, etc)
library(ggplot2) # graficos
library(janitor) # arruma os nomes e faz a tabela de frequencia
library(lubridate) # datas
library(hms) # horarios
library(knitr) # deixa a tabela bonitinha com o kable
library(readxl) # le arquivo do excel
library(stringr) # mexe com o texto
library(tidyr) # reorganiza a tabela

# pasta onde estao os meus arquivos 
setwd("C:/Users/ketly/OneDrive/Documentos/Aula")

# le a planilha e arruma os dados
anuros <- read_xlsx( path = "anuros_formatado.xlsx", # arquivo
                     sheet = "Espécies coletadas em campo" ) %>% # aba da planilha
  clean_names() %>% # arruma os nomes das colunas
  # encurta os nomes muito grandes
  rename( "sexo" = sexo_f_ou_m,
          "figado_removido" = figado_retirado_para_rv,
          "sinais_clinicos" = sinais_clinicos_de_rv_ou_bd,
          "coletores" = responsaveis_pela_coleta,
          "solidos_totais_ppm" = tds_solidos_totais_dissolvidos_em_ppm,
          "incidencia_uv275" = uv275_au_cm,
          "ph" = p_h ) %>%
  # troca "Sim" e "Não" por TRUE e FALSE
  mutate( swab = case_when( passou_swab == "Sim" ~ TRUE,
                            passou_swab == "Não" ~ FALSE ) ) %>%
  mutate( figado = case_when( figado_removido == "Sim" ~ TRUE,
                              figado_removido == "Não" ~ FALSE ) ) %>%
  mutate( clinicos = case_when( sinais_clinicos == "Sim" ~ TRUE,
                                sinais_clinicos == "Não" ~ FALSE ) ) %>%
  # junta data e horario em apenas uma coluna
  mutate( timestamp = ymd( data_de_coleta, tz = "America/Sao_Paulo" ) +
            ymd_hms( horario_de_coleta ) %>% as_hms(.) ) %>%
  # tira as colunas que nao vao ser usadas na analise 
  select( -c( tamanho_cm,
              sexo,
              peso,
              n_de_tombo,
              licenca_de_coleta,
              coletores,
              observacoes,
              imagem,
              passou_swab,
              figado_removido,
              sinais_clinicos,
              data_de_coleta,
              horario_de_coleta ) ) %>%
  # deixar pH, solidos e UV como numero (trocar virgula por ponto)
  mutate_at( c( "ph", "solidos_totais_ppm", "incidencia_uv275" ),
             ~as.numeric( str_replace( ., ",", "." ) ) )

str( anuros ) # vê o tipo de cada coluna
summary( anuros ) # resumo rapido de cada coluna


# tabela de contingencia

# especie x municipio com totais
anuros %>%
  tabyl( especie, municipio ) %>% # conta os animais por especie e municipio
  adorn_totals( c( "row", "col" ) ) %>% # coloca os totais nas linhas e colunas
  kable( ., format = "rst" ) # formata a tabela

# especie x municipio em porcentagem (por linha)

anuros %>%
  tabyl( especie, municipio ) %>% # conta por especie e municipio
  adorn_totals( c( "row", "col" ) ) %>% # coloca os totais
  adorn_percentages( c( "row" ) ) %>% # porcentagem em relacao ao total da linha
  adorn_pct_formatting( digits = 2 ) %>% # duas casas decimais
  adorn_ns() %>% # coloca o n entre parenteses
  kable( ., format = "rst" ) # formata a tabela

# microhabitat x municipio com totais

anuros %>%
  tabyl( microhabitat, municipio ) %>% # conta por microhabitat e municipio
  adorn_totals( c( "row", "col" ) ) %>% # coloca os totais
  kable( ., format = "rst" ) # formata a tabela

# microhabitat x municipio em porcentagem (por coluna)

anuros %>%
  tabyl( microhabitat, municipio ) %>% # conta por microhabitat e municipio
  adorn_totals( c( "row", "col" ) ) %>% # coloca os totais
  adorn_percentages( c( "col" ) ) %>% # porcentagem em relacao ao total da coluna
  adorn_pct_formatting( digits = 2 ) %>% # duas casas decimais
  kable( ., format = "rst" ) # formata a tabela


# media e dp das variaveis da agua em cada municipio
agua_stats <- anuros %>%
  summarise( ph_medio = mean( ph, na.rm = TRUE ), # media do pH (na.rm ignora os NA)
             ph_dp = sd( ph, na.rm = TRUE ), # dp do pH
             solidos_medio = mean( solidos_totais_ppm, na.rm = TRUE ), # media dos solidos
             solidos_dp = sd( solidos_totais_ppm, na.rm = TRUE ), # dp dos solidos
             uv_medio = mean( incidencia_uv275, na.rm = TRUE ), # media do UV
             uv_dp = sd( incidencia_uv275, na.rm = TRUE ), # dp do UV
             .by = municipio ) # separado por municipio

agua_stats # mostra o resultado

# quantos individuos em cada municipio
agua_n <- anuros %>%
  group_by( municipio ) %>% # agrupa por municipio
  count(.) %>% # conta as linhas de cada grupo
  ungroup(.) # tira o agrupamento

agua_n # mostra o n

# tabela final
inner_join( agua_stats, agua_n ) %>% # junta as duas tabelas pelo municipio
  # nomes das colunas pra aparecer na tabela
  rename( "Município" = municipio,
          "Média pH" = ph_medio,
          "DP pH" = ph_dp,
          "Média TDS (ppm)" = solidos_medio,
          "DP TDS (ppm)" = solidos_dp,
          "Média UV275" = uv_medio,
          "DP UV275" = uv_dp,
          "N" = n ) %>%
  kable( ., format = "rst", digits = 2 ) # formata com 2 casas decimais

# graficos

# quantos individuos de cada especie por municipio
ggplot( data = anuros,
        mapping = aes( x = municipio, # municipio no eixo x
                       fill = especie ) ) + # cada especie de uma cor
  geom_bar( color = "darkgray" ) + # barras empilhadas com borda cinza
  theme_test() + # tema
  labs( x = "Município", # nome do eixo x
        y = "Frequência", # nome do eixo y
        title = "Anuros coletados por município", # titulo
        fill = "Espécie" ) + # titulo da legenda
  theme( axis.text = element_text( size = 12 ), # tamanho do texto dos eixos
         axis.title = element_text( size = 14 ), # tamanho do nome dos eixos
         plot.title = element_text( size = 18, hjust = 0.5 ), # titulo no meio
         legend.text = element_text( size = 10, face = "italic" ) ) # especies em italico

# histograma do pH
g <- ggplot( data = anuros,
             mapping = aes( x = ph ) ) + # pH no eixo x
  geom_histogram( bins = 15, # quantidade de barras
                  color = "darkgray", # borda cinza
                  fill = "darkgreen", # cor das barras
                  alpha = 0.25 ) + # deixa transparente
  theme_test() + # tema
  labs( x = "pH", # nome do eixo x
        y = "Frequência", # nome do eixo y
        title = "pH da água nos pontos de coleta" ) + # titulo
  theme( axis.text = element_text( size = 12 ), # tamanho dos numeros dos eixos
         axis.title = element_text( size = 14 ), # tamanho do nome dos eixos
         plot.title = element_text( size = 18, hjust = 0.5 ) ) # titulo no meio

g # mostra o grafico

# salva o histograma em pdf
ggsave( plot = g,
        filename = "anuros_ph.pdf", # nome do arquivo
        device = "pdf", # formato
        width = 8.5, # largura
        height = 5.5, # altura
        units = c( "in" ) ) # em polegadas
