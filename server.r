
cat(paste0(pryr::mem_used(),"..\n"))
default_gene = "Mp1g24140_MpC3HDZ"
default_gene2 = "Mp2g05070_MpBHLH12"

load("./Data/Expression_matrices.Rda")
cat("2 - DONE loading expression matrices!\n")

source("./shiny_light_transcriptomes_functions.r")
cat("2 - DONE loading plot functions!\n")


# Define server logic required to summarize and view the selected dataset
shinyServer(function(input, output, session) {

   # dependent on expression type, select matrix
    lines_datasetInput <- reactive({
			switch(input$exp_type,
			       "norm. counts" = as.matrix(shiny_treatment_means),
			       "log-norm. counts" = as.matrix(shiny_treatment_means_log))
			       	})
					
   # dependent on marker inclusiveness type, select matrix
      br_datasetInput <- reactive({
			switch(input$br_gene_list,
			       "All genes (19,355)" = as.matrix(shiny_brmat),
			       "Light mrks only (808)" = as.matrix(shiny_brmatf))
				   	})
					

   output$light_lines_plot <- renderPlot({
    ssp_plot_lines (matn = lines_datasetInput(),
    				metad = shiny_metadata,
    				reg = 1,
    				gene = as.character(input$gene_bar),
    				plot_far_red = input$FR,
    				plot_pdf = FALSE,
    				plot_png = FALSE,
    				plot_filename = NULL,
    				plot_interactive = TRUE)
    
   }) # linesplot


output$BR_triplet <- renderPlot({
   
   m = br_datasetInput()
		par(mar=c(5,5,2,2),bty="L",mfcol=c(1,3))
		
		plot(m[,"Blue_30"],m[,"Red_30"],
		pch=19,
		cex=0.5,
		xlim=range(m),
		ylim=range(m),
	 	col="#00000050",
		main = "30 minutes",
		xlab = "Blue / White",
		ylab = "Red / White",
		cex.lab=1.25,cex.axis=1.25,cex.main=1.5)
		abline(v=0,lwd=1,col="lightblue")
		abline(h=0,lwd=1,col="lightblue")
		abline(b=1,a=0,lwd=2,lty=2,col="grey")
if ((input$gene_bar) %in% rownames(m)) {
points(m[input$gene_bar,"Blue_30"],m[input$gene_bar,"Red_30"],
	   pch=19,
	   cex=1,
	   col="green3") }

		plot(m[,"Blue_60"],m[,"Red_60"],
		pch=19,
		cex=0.5,
		xlim=range(m),
		ylim=range(m),
	 	col="#00000050",
		main = "60 minutes",
		xlab = "Blue / White",
		ylab = "Red / White",
		cex.lab=1.25,cex.axis=1.25,cex.main=1.5)
		abline(v=0,lwd=1,col="lightblue")
		abline(h=0,lwd=1,col="lightblue")
		abline(b=1,a=0,lwd=2,lty=2,col="grey")
if ((input$gene_bar) %in% rownames(m)) {
points(m[input$gene_bar,"Blue_60"],m[input$gene_bar,"Red_60"],
	   pch=19,
	   cex=1,
	   col="green3") }


		plot(m[,"Blue_180"],m[,"Red_180"],
		pch=19,
		cex=0.5,
		xlim=range(m),
		ylim=range(m),
	 	col="#00000050",
		main = "180 minutes",
		xlab = "Blue / White",
		ylab = "Red / White",
		cex.lab=1.25,cex.axis=1.25,cex.main=1.5)
		abline(v=0,lwd=1,col="lightblue")
		abline(h=0,lwd=1,col="lightblue")
		abline(b=1,a=0,lwd=2,lty=2,col="grey")
if ((input$gene_bar) %in% rownames(m)) {
points(m[input$gene_bar,"Blue_180"],m[input$gene_bar,"Red_180"],
	   pch=19,
	   cex=1.5,
	   col="green3") }


#dev.off()
}) # BR triplet plot
   


output$panel_5trajectories <- renderPlot({

ref_treatment = "Dark_0"
que_treatments = c(paste0("Dark_",c("30","60","180","720","1440")),
				   paste0("White_",c("30","60","180","720","1440")),
				   paste0("Blue_",c("30","60","180","720","1440")),
				   paste0("Red_",c("30","60","180","720","1440")),
				   paste0("FarRed_",c("30","60","180","720","1440")))
que_colors = scales::alpha(c(rep("black",5),
					rep("navajowhite2",5),
					rep("blue",5),
					rep("red",5),
					rep("red3",5)),0.5)
que_ylabs = 	  c(paste0("Dark (",c("30 min.)", "60 min.)","180 min.)", "720 min.)","1440 min.)")),
					paste0("White (",c("30 min.)", "60 min.)","180 min.)", "720 min.)","1440 min.)")),
					paste0("Blue (",c("30 min.)", "60 min.)","180 min.)", "720 min.)","1440 min.)")),
					paste0("Red (",c("30 min.)", "60 min.)","180 min.)", "720 min.)","1440 min.)")),
					paste0("Far-Red (",c("30 min.)", "60 min.)","180 min.)", "720 min.)","1440 min.)")))
					
									
par(mar=c(6,5,0,1),mfrow = c(5,5),bty="L")

for (i in 1:25) {
	plot(shiny_26samples[,ref_treatment],shiny_26samples[,que_treatments[i]],
		pch = 19,
		cex = 0.3,
		col = que_colors[i],
		ylim = shiny_26samples_range,
		xlim = shiny_26samples_range,
		cex.axis = 1.5,
		cex.lab = 1.5,
		ylab = que_ylabs[i],
		xlab = "Time Zero")
	abline(b=1,a=0,lty=2,lwd=2,col="grey")
	abline(b=1,a=-1,lty=2,lwd=1,col="lightblue")
	abline(b=1,a=1,lty=2,lwd=1,col="lightblue")
	points(shiny_26samples[input$gene_bar,ref_treatment],shiny_26samples[input$gene_bar,que_treatments[i]],
			pch = 19,
			cex = 1.5,
			col = "green3")
}



}) # panel_5trajectories plot
   
   
   
   



###   ### correlation scatters
###   output$scatter_corr <- renderPlot({
###   #
###   par(bty="L",mgp=c(2.7,0.8,0),mar=c(4,4,1,1))
###   plot(shiny_tablog[input$gene_bar,],
###        shiny_tablog[input$gene_corr_y,],
###   	 xlab = as.character(input$gene_bar),
###   	 ylab = as.character(input$gene_corr_y),
###   	 cex.axis=1.5,cex.lab=1.5,
###      	 col=day_colors,
###   	 cex=1.5,
###   	 pch=19)
###   #abline(b=1,a=0,lty=2,col="orange",lwd=2)
###   grid()
###   #
###   }) # xy correlation plot


### Wednesday - make the 5 x 5 panel 









############ Download buttons

output$lineplot_export = downloadHandler(
	filename = paste0(substr(Sys.time(),1,10),"_",as.character(input$gene_bar),"_","lines_plot_output.pdf"),
    content = function(filename) {
				  					  
metad_levels = sort(as.numeric(names(table(shiny_metadata$time))))
shiny_metadata$time = factor(shiny_metadata$time,levels = metad_levels)
time_factors_d = c(1,4,5,3,6,2)
time_factors_nd = c(3,4,2,5,1)				  
e_d = lines_datasetInput()[as.character(input$gene_bar),grepl("^Dark_",colnames(lines_datasetInput()))][time_factors_d]
e_w = lines_datasetInput()[as.character(input$gene_bar),grepl("^White_",colnames(lines_datasetInput()))][time_factors_nd]
e_r = lines_datasetInput()[as.character(input$gene_bar),grepl("^Red_",colnames(lines_datasetInput()))][time_factors_nd]
e_b = lines_datasetInput()[as.character(input$gene_bar),grepl("^Blue_",colnames(lines_datasetInput()))][time_factors_nd]

if (input$FR) { 
e_fr = lines_datasetInput()[as.character(input$gene_bar),grepl("^FarRed_",colnames(lines_datasetInput()))][time_factors_nd] 
y_range = c(0,max(c(e_d,e_w,e_r,e_b,e_fr),na.rm=TRUE)) } else {
y_range = c(0,max(c(e_d,e_w,e_r,e_b),na.rm=TRUE))
}


pdf(filename,width=800/100,height=300/100)
	
par(mar=c(5,5,1,1),mgp=c(3,0.8,0), bty="L")
plot(e_d, lwd=3,type="b",pch=19,cex=1.5,col="black",
	 cex.axis=1.5,cex.lab=1.5,
	 ylim = y_range,
	 xaxt="n",
	 yaxt="n",
	 ylab = as.character(input$gene_bar),
	 xlab = "Time (minutes)"
	 )
magaxis(2,cex=1.5,las=2,cex.axis=1.5,tcl=(-0.5))
axis(1,at=1:length(metad_levels),labels=metad_levels,cex.axis=1.5)
lines(2:length(metad_levels),e_w,lwd=3,type="b",pch=19,cex=1.5,col="navajowhite2")
lines(2:length(metad_levels),e_r,lwd=3,type="b",pch=19,cex=1.5,col="red")
lines(2:length(metad_levels),e_b,lwd=3,type="b",pch=19,cex=1.5,col="blue")
	if ((input$FR)) {
lines(2:length(metad_levels),e_fr,lwd=3,type="b",pch=19,cex=1.5,col="red3")
	}

dev.off() 

## ssp_plot_lines (matn = lines_datasetInput(),
## 				metad = shiny_metadata,
## 				reg = 1,
## 				gene = as.character(input$gene_bar),
## 				plot_far_red = input$FR,
## 				plot_pdf = FALSE,
## 				plot_png = TRUE,
## 				plot_filename = filename,
## 				plot_interactive = FALSE)
    }
) 


}) # Server





