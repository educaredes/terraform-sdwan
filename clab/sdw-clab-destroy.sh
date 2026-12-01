#!/bin/bash

echo 'Closing consoles...'
./sdw-clab-consoles.sh close

echo 'Done!'

echo ''
echo ''

echo 'Destroying containerlab Internet scenario...'

sudo containerlab destroy --topo sdedge-nfv-internet.yaml
sudo rm -Rf /tmp/.clab
sudo ovs-vsctl --if-exists del-br Internet

echo 'Done!'

echo ''
echo ''

echo 'All done!'