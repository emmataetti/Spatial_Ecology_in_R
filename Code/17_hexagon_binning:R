# code for hexagon binning graph

# install the package from the CRAN
# install.packages("hexbin")
library(hexbin)
library(terra)
library(imageRy)

# importing data
im.list()
# "sentinel.dolomites.b2.tif" blue                       
# "sentinel.dolomites.b3.tif" green                       
# "sentinel.dolomites.b4.tif" red                       
# "sentinel.dolomites.b8.tif" NIR

sentdol <- im.import("sentinel.dolomites")
n <- ncell(sentdol) 
l <- nlyr (sentdol)
n+l # the total numer of data, huge dataset!

# common plot
plot(sentdol[[1]], sentdol[[2]]) 
# from R: Messaggio di avvertimento:[plot] plot used a sample of 10.1% of the cells


