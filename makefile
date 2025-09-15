TAR = cacti

.PHONY: dbg opt depend clean clean_dbg clean_opt

all: dbg

dbg: $(TAR).mk obj_dbg
	@$(MAKE) TAG=dbg -C . -f $(TAR).mk

opt: $(TAR).mk obj_opt
	@$(MAKE) TAG=opt -C . -f $(TAR).mk

obj_dbg:
	mkdir $@

obj_opt:
	mkdir $@

clean: clean_dbg clean_opt

clean_dbg: obj_dbg
	@$(MAKE) TAG=dbg -C . -f $(TAR).mk clean
	rm -rf $<

clean_opt: obj_opt
	@$(MAKE) TAG=opt -C . -f $(TAR).mk clean
	rm -rf $<

run_all: cacti
	./cacti -infile cache_L1d.cfg > cacti_L1d.txt
	./cacti -infile cache_L1i.cfg > cacti_L1i.txt
	./cacti -infile cache_L2.cfg  > cacti_L2.txt
	./cacti -infile cache_L3.cfg  > cacti_L3.txt

