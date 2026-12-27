.DELETE_ON_ERROR:

# Ubuntu's mandoc builds the live page. It writes no main element, but the macOS one does.
# Remove both main tags when Ubuntu's mandoc writes its own.
dist/index.html: lorenzo.7 head.html style.css favicon.svg
	mandoc -T lint -W warning lorenzo.7
	mkdir -p dist
	cp lorenzo.7 style.css favicon.svg dist
	{ cat head.html && echo '<main>' && mandoc -T html -O fragment lorenzo.7 && echo '</main>'; } > $@
