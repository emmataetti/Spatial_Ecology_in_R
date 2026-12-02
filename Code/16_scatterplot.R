# Code to perform scatterplots between layers

# Packages
library(terra)
library(imageRy)

# Importing images
im.list()
ndvi <- im.import("Sentinel2_NDVI")

# Layers:
# February
# May
# August
# November

names(ndvi)<- c("FEB", "MAY", "AUG", "NOV")
ndvi

# Rough scatterplot
plot(ndvi[[1]], ndvi[[2]])

# Using Locally Estimated Scatterplot Smoothing
# copy/paste the function im.loess() inside R
# link to the fnction: https://github.com/ducciorocchini/imageRy/blob/main/R/im.loess.R
# or intead of copy/paste everything you can use source() function and change the name of the link (ask to chat the new name)
source("https://raw.githubusercontent.com/ducciorocchini/imageRy/main/R/im.loess.R")

# now you can use it
im.loess(ndvi[[1]], ndvi[[2]])

# exercise: change the number of points to 100
im.loess(ndvi[[1]], ndvi[[2]], n=100)
# the correlation changes and the confident interval are wider

# decrease the sample to 10 and look what happens to p and CIs
im.loess(ndvi[[1]], ndvi[[2]], n=10)

# the graphs are different in genral since there is a random selection of points
# use the seed parameter to make a common graph seed=2, n=100
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2)
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=3)

# there is also the possibility to add the regression line
# REGRESSION LINE: y= a + bx approximating the best all the points
# called also OLS: Ordinary Latest Square
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2, reg_line=TRUE)

# check if may and feb have the same value
# one to one line: slope 1, intercept=0, y=a+bx=0+1x, y=x
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# ex: plot the AUG image on top of the FEB image and demostrate the same:
# NDVI is always higher in August
im.loess(ndvi[[1]], ndvi[[3]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# try with August and November
im.loess(ndvi[[4]], ndvi[[3]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# if i put nov/nov the point are following the line
im.loess(ndvi[[4]], ndvi[[4]], n=100, seed=2)

# changing axis lables
im.loess(ndvi[[4]], ndvi[[3]], n=100, seed=2, 
         reg_line=TRUE, one_to_one_line=TRUE,
        xlab="NDVI November", ylab="NDVI August") # name for the axis













