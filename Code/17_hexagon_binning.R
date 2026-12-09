# code for hexagon binning graph

# install the package from the CRAN
# install.packages("hexbin")
library(hexbin)
library(terra)
library(imageRy)
library(ggplot2)
library(viridis)

# importing data
im.list()
# "sentinel.dolomites.b2.tif" blue                       
# "sentinel.dolomites.b3.tif" green                       
# "sentinel.dolomites.b4.tif" red                       
# "sentinel.dolomites.b8.tif" NIR

sentdol <- im.import("sentinel.dolomites")
n <- ncell(sentdol) 
l <- nlyr (sentdol)
n*l # the total numer of data, huge dataset!

# common plot
plot(sentdol[[1]], sentdol[[2]]) 
# from R: Messaggio di avvertimento:[plot] plot used a sample of 10.1% of the cells
plot(sentdol[[1]], sentdol[[4]])

# Passing data to a dataframe
blu <- as.data.frame(sentdol[[1]])
NIR <- as.data.frame(sentdol[[4]])

# Checking the set
head(blu)
head(NIR)

# Hexagon binning
hb <- hexbin(blu[[1]], NIR[[1]])
plot(hb)

# Change the number of bins
hb <- hexbin(blu[[1]], NIR[[1]], xbins=10)
plot(hb)

hb <- hexbin(blu[[1]], NIR[[1]], xbins=1000)
plot(hb)

hb <- hexbin(blu[[1]], NIR[[1]], xbins=100)
plot(hb)

# Using ggplot2 to create hexagon binning
rn <- data.frame(x=rnorm(10000), y=rnorm(10000))

# Checking the dataset
pairs(rn)
hist(rn$x)
hist(rn$y)
head(rn)

# Applying the ggplot() function 
# Common ggplot plot
ggplot(rn, aes(x=x, y=y)) +
  geom_point() +    # usign points
  coord_fixed()

# hexagon binning plot
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +     # using hex
  coord_fixed()

# Hexagon binning plot
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() 

# Changing the legend
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako")

# Changing the diection o fcolors
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction=-1)

# Export the plot in pdf
pdf("hexagons.pdf")
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction=-1)
dev.off()

# Export to jpg
jpeg("hexagons.jpg")
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction=-1)
dev.off()

