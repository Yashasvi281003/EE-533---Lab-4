#!/bin/bash

if [ "$#" -le 0 ]; then
    echo "$0 <PASSWORD>"
    exit 1
fi

PW=$1

gnome-terminal -- bash -c "sshpass -p $PW ssh -o StrictHostKeyChecking=no netfpga@nf7.usc.edu; exec bash" &
gnome-terminal -- bash -c "ssh node2@nf8.usc.edu; exec bash" &
gnome-terminal -- bash -c "ssh node2@nf9.usc.edu; exec bash" &
gnome-terminal -- bash -c "ssh node2@nf5.usc.edu; exec bash" &
gnome-terminal -- bash -c "ssh node2@nf6.usc.edu; exec bash" &
