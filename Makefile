owas-container.img: librelane.img

%.img : %.def
	$(ECHO) ### building $@ from $< ###
	@SINGULARITY_BIND="" APPTAINER_BIND="" apptainer build --fakeroot $@ $<
