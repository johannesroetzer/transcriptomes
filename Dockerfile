FROM rocker/shiny:latest

# copy app into Shiny Server directory
COPY . /srv/shiny-server/mplight/

# install any extra R packages your app needs
RUN R -e "install.packages(c(''shinyWidgets','plotfunctions','magicaxis','psych','scales'), repos='https://cloud.r-project.org')"

# expose port
EXPOSE 3838

# run shiny server
CMD ["/usr/bin/shiny-server"]
