library(terra)
library(imageRy)
library(cblindplot)

ndvirain <- im.import("NDVI_rainbow.png")

cblind.plot(ndvirain, cvd= "protanopia") #cvd: color vision disease
cblind.plot(ndvirain, cvd= "deuteranopia")
cblind.plot(ndvirain, cvd= "tritanopia")
