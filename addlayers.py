import os, sys

# setupsdk sets ROOT environment variable
root = os.getenv('ROOT')
if root is None:
    sys.exit('Error: source setupsdk before running this script')

# Search for layers to add
vmdir = os.getcwd()
layers = [f for f in os.listdir(vmdir) if f.startswith('meta-')]

# Switch to build directory to use bitbake-layers
build = os.path.join(root, 'build')
os.chdir(build)
for l in layers:
    layerpath = os.path.join(vmdir, l)
    os.system('bitbake-layers add-layer {}'.format(layerpath))
