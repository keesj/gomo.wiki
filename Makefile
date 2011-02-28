#
#
# Basic rule to create html files based on textile. 
# This code depens on http://redcloth.org/
%.html:%.textile
	redcloth $< > $@
