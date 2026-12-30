# VP8/VP9 decode for web video; not in the default
# PACKAGECONFIG, and without it MSE reports vpx unplayable.
PACKAGECONFIG:append = " vpx"
