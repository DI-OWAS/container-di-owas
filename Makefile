owas-container.img: librelane.img ghdl.img

ghdl.img:
	@SINGULARITY_BIND="" APPTAINER_BIND="" apptainer pull ghdl.img docker://ghdl/ghdl:6.0.0-mcode-ubuntu-24.04

%.img : %.def
	$(ECHO) ### building $@ from $< ###
	@SINGULARITY_BIND="" APPTAINER_BIND="" apptainer build --fakeroot --ignore-fakeroot-command $@ $<
