#Nome: Ketlyn Leticia Garcia Grezzana

#Leitura dos dados

install.packages('here') #Instala o pacote 'here'
library(here) #Carregar o pacote 
dados <- read.csv(here('dados', 'dados_processados', 'dados_processados.csv'), sep = ';') #Abre o arquivo que está na pasta 'dados'
dados <- read.csv('dados/dados_processados/dados_processados.csv', sep = ';') #Outra forma de abrir os dados, sem o 'here'


#Configuração do Git e integração com RStudio - 

##Utilizando o pacote usethis

install.packages('usethis')
library(usethis)
use_git_config(user.name = "ketlyngrezzana", user.email = "ketlyngrezzana@gmail.com")

##Utilizando o pacote gitcreds - Mais recomendada

install.packages('gitcreds')
library(gitcreds)

##Criar o token no Github
library(usethis)
create_github_token()

##Registar esse token gerado em nosso computador

library(gitcreds)
gitcreds::gitcreds_set() #No console aparecerá a mensagem para digitar o token, copie o token e cole 

##Conectando Git, RStudio e Github pela primeira vez
###Criar o repositório no Github






