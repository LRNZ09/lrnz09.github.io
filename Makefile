.DELETE_ON_ERROR:

dist/index.html: lorenzo.7 head.html style.css favicon.svg
	mandoc -T lint -W warning lorenzo.7
	mkdir -p dist
	cp lorenzo.7 style.css favicon.svg dist
	{ cat head.html && mandoc -T html -O fragment lorenzo.7 && echo '</main>'; } > $@
