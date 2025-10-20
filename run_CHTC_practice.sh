#!/bin/bash

k=$(($1 + 1))

echo $k #k = rep number (useful for debugging, optional)

Rscript CHTC_practice_sim.R -rep $k # telling Condor to run our R script