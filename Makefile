# SPDX-FileCopyrightText: 2026 Konrad Jansen
# SPDX-FileCopyrightText: 2026 Vincent Quentin Ulitzsch
# SPDX-FileCopyrightText: 2026 Niclas Kuehnapfel
# SPDX-License-Identifier: Apache-2.0

HW_CONFIG = hw_config.cfg
TB_CONFIG = tb_config.cfg
include $(HW_CONFIG)
include $(TB_CONFIG)

# Check if all required variables are set
REQUIRED_HW_CFG_VARS = TOP_NAME TARGET_FFS_PREFIX VERILATOR RTL_SOURCES GPIO_ADDR TIMER_ADDR MEMSIZE VERILATOR_OPTS
REQUIRED_TB_CFG_VARS = BINARY OUT_DIR START_RESET_CYCLE RESET_DURATION HASHING_PERIODICITY NUM_ENTRIES_HASH_CACHE_POWER HASH_CACHE_BUCKET_ELEMS_LIMIT NUM_ENTRIES_SAME_RES_LIST NUM_BLOCKS_FACTOR_SAME_RES_LIST FIXED_USER_CPPFLAGS USER_CPPFLAGS

$(foreach v, $(REQUIRED_HW_CFG_VARS), \
    $(if $($v),,$(error "Error: Please provide '$v' in hw_config.cfg!")))

$(foreach v, $(REQUIRED_TB_CFG_VARS), \
    $(if $($v),,$(error "Error: Please provide '$v' in tb_config.cfg!")))

RTL_INCLUDES = $(addprefix -I, $(RTL_INC_DIRS))
RTL_HEADERS = $(wildcard $(addsuffix /*.v,   $(RTL_INC_DIRS)) \
                         $(addsuffix /*.vh,  $(RTL_INC_DIRS)) \
                         $(addsuffix /*.sv,  $(RTL_INC_DIRS)) \
                         $(addsuffix /*.svh, $(RTL_INC_DIRS)))
# Do sort to remove duplicates
RTL_COMPLETE = $(sort $(abspath $(RTL_SOURCES) $(RTL_HEADERS)))

all: obj_dir/V$(TOP_NAME) firmware/firmware.hex

###########################################################################
##### Building Verilator's object directory and the simulation files  #####
###########################################################################

obj_dir/V$(TOP_NAME): obj_dir/V$(TOP_NAME).mk sim_main.cpp $(TB_CONFIG)
	touch sim_main.cpp
	make USER_CPPFLAGS=$(USER_CPPFLAGS) -j `nproc` -C obj_dir -f V$(TOP_NAME).mk

obj_dir/V$(TOP_NAME).mk: $(RTL_COMPLETE) $(HW_CONFIG) $(VERILATOR)_bin
	rm -rf obj_dir
	$(VERILATOR) $(VERILATOR_OPTS) $(USER_VERILATOR_OPTS) $(RTL_INCLUDES) $(RTL_SOURCES)

# Don't try to build RTL files
%.v: ;
%.vh: ;
%.sv: ;
%.svh: ;

#################################
##### Building the firmware #####
#################################

firmware/firmware.hex: $(BINARY) firmware/makehex.py $(TB_CONFIG)
	python3 firmware/makehex.py $(BINARY) > firmware/firmware.hex
$(BINARY):
	$(error "Error: The file $(BINARY) does not exist!")

$(HW_CONFIG) $(TB_CONFIG) firmware/makehex.py sim_main.cpp:
	$(error "Error: The file $@ seems to have gone missing!")

clean:
	rm -rf obj_dir
	rm -f firmware/firmware.hex
