#!/bin/bash

DATE=$(date +%d%m%y)

for seed in {0..7}; do
    ./run ./run-pythia 10000000 pythia_${seed}.root ${seed} &
done

wait

hadd /storage/physics/phupzd/project/data/${DATE}/output_data.root /storage/physics/phupzd/project/data/pythia_{0..7}.root
