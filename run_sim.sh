#!/bin/bash

# Get the name of the top module from the hw_config file
TOP_NAME=$(grep "^TOP_NAME=" hw_config.cfg | cut -d'=' -f2 | tr -d '\r')

./obj_dir/V$TOP_NAME +firmware=firmware/firmware.hex +timeout=80000000 $@
