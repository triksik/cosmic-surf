# Opus decode for web video/audio; not in the default
# PACKAGECONFIG, and without it MSE reports opus unplayable.
PACKAGECONFIG:append = " opus"
