bitcoin <-read.csv("C:/Users/EFG/Downloads/btc_mensal2.csv - Página1.csv")
head(bitcoin)
str(bitcoin)

#limpeza de dados
#Converter caractere para numero
bitcoin$preco<- gsub ("[^0-9,]","",bitcoin$preco)

#Trocar virgula por ponto
bitcoin$preco <- gsub(",",".", bitcoin$preco)

#Converter para calculo em numero
bitcoin$preco <- as.numeric(bitcoin$preco)

#3º passo - maior ou menor
#maior preco
max(bitcoin$preco)
#menor preco
min(bitcoin$preco)
#media de preco
mean(bitcoin$preco)

#4º passo- grafico de vevolucao do preco
library(ggplot2)
  ggplot(bitcoin, aes(x=mes, y=preco, group=1))+
    geom_line(size=1.2)+
    geom_point(size=3)+
    labs(
      title = "Evolução do preço do Bitcoin",
      x="Mês",
      y="Preço"
    )

  #5º Variação   