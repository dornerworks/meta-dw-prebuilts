import os
from pathlib import Path

def makeconf(layer, others):
    # Remove "meta-" from layer name
    conf = layer[5:]
    # Check that the multiconfig/ directory exists
    mcdir = os.path.join(layer, 'conf', 'multiconfig')
    Path(mcdir).mkdir(parents=True, exist_ok=True)
    # Open the config file
    filename = os.path.join(mcdir, conf + '.conf')
    file = open(filename, 'w')
    # Set build directory and mask other VM layers
    file.write('TMPDIR = "${{TOPDIR}}/{}"\n\n'.format(conf))
    file.write('# Mask files from other VMs\n')
    for l in others:
        if l != layer:
            file.write('BBMASK += "{}/"\n'.format(l))
    file.close()

layers = [f for f in os.listdir() if f.startswith('meta-vm')]
for l in layers:
    makeconf(l, layers)
