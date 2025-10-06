
#Laboratorio 30 : Merge de tablas


#Instalar paqueteria data table
install.packages("data.table")
library(data.table)
choose.files()

green.products <-read.csv("C:\\Users\\Cony\\Documents\\1.- UAEH\\3.- Doctorado UAEH\\4.- Cuarto Semestre Complejidad\\Modulo III\\1.- Laboratorios\\Lab 30\\green products.csv")
all.products <- read.csv("C:\\Users\\Cony\\Documents\\1.- UAEH\\3.- Doctorado UAEH\\4.- Cuarto Semestre Complejidad\\Modulo III\\1.- Laboratorios\\Lab 30\\COMPLETE_YEARS_PRODUCTS.csv")  

green.products <- as.data.table(green.products)
all.products <- as.data.table(all.products)


#Crear el merge
#Generar dataframe

merge.allproducts = merge(all.products,green.products, by = "product_code")
merge.full = merge(all.products,green.products, by = "product_code",all.x = TRUE)



write.csv(merge.full,file="merge.full.csv")
