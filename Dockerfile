FROM rocker/shiny:latest

# copy app into Shiny Server directory
COPY . /srv/shiny-server/mplight/

# install any extra R packages your app needs
RUN R -e "install.packages(c('shinyWidgets','plotfunctions','magicaxis','psych','scales', 'pryr'), repos='https://cloud.r-project.org')"
RUN chown -R shiny:shiny /srv/shiny-server

# expose port
EXPOSE 3838
USER shiny

# run shiny server
CMD R -e 'shiny::runApp("/srv/shiny-server/mplight", port = 3838, host = "0.0.0.0")'