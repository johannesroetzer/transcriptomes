require(shiny)
require(shinyWidgets)
require(plotfunctions)
require(magicaxis)
require(psych)
require(scales)


#cat("loading gene names..\n")
source("./shiny_light_transcriptomes_functions.r")
cat("1 - DONE loading plot functions!\n")

load("./Data/Expression_matrices.Rda")
cat("1 - DONE loading data! \n")

default_gene = "BBX2_Mp3g20050"
default_gene2 = "BBX3_Mp3g19670"


# Define UI for dataset viewer application
	shinyUI(
#pageWithSidebar(
		fluidPage(
# Application title
			headerPanel(title = "Dissecting transcriptional responses of Marchantia thallus (v0.1)", 
						windowTitle = "5 light conditions X 5 time points X 3 replicates in each"),
			#img(src="mainPanel_image_fig1_small.png", align = "center"),


			
####################################
#### Dynamics page
##
#
#mainPanel( 

tabsetPanel(

	tabPanel("Light transcriptomes overview (30 minutes - 24 hours)",
		sidebarPanel(width=4.2,
  
               h5(textOutput("url_1")),
				  shinyWidgets::pickerInput(
				  inputId = "gene_bar", 
				  label = "Enter gene name (Mp-tak1-5.1):", 
				  choices = shiny_gene_list,
			selected = default_gene,
			options = shinyWidgets::pickerOptions(liveSearch = TRUE, liveSearchNormalize = TRUE, liveSearchStyle = "contains"),
			multiple = FALSE
		)),
		
		
		
		

################ show here ordered expresion of 1-3 genes  
mainPanel(
	plotOutput("light_lines_plot",width=850,height=350),
	
		fluidRow(				 
		column(4, radioButtons(inputId = "exp_type",
								choices = c("1 per 100k" = "norm. counts",
											"log2 (1 per 100k)" = "log-norm. counts"),
								selected = "log-norm. counts",
								label = "Expression values:")),	  
		column(3,radioButtons(inputId = "FR",
							   choices = c("Include" = TRUE,
										   "Exclude" = FALSE),
								selected = FALSE,
								label = "Far-red Samples:")),
		column(2,downloadButton('lineplot_export', "Download pdf"))
		
		#column(6,plotOutput("scatters_xy",width=800,height=200))

			#),
	
		
		), # fluidRow

	br(),
	hr(),
	br(),

	fluidRow(
	column(6, radioButtons(inputId = "br_gene_list",
								choices = c("Light mrks only (808)" = "Light mrks only (808)",
											"All genes (19,355)" = "All genes (19,355)"),
								selected = "Light mrks only (808)",
								label = "Blue/Red enrichment analysis"))),

	plotOutput("BR_triplet",width=900,height=300), # fluidRow
	
	br(),
	hr(),
	br(),
	
	plotOutput("panel_5trajectories",width=900,height=1000), # fluidRow

	)))
	# mainPanel+tabpanel+tabsetPanel



) #fluid page

) #UI
