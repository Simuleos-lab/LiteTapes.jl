## .- .- .. . .. . - - -  - . - .. --. .- -..- -
# MARK: lite interface
# Overwrite base methods to include disk handling

import LiteBlobs.lite_push!
function LiteBlobs.lite_push!(tb::TapeBatch, bl::TapeBlob)
    _ondemand_hardload_diskdepot!(tb)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_push!(tb, bl)
end

import LiteBlobs.lite_getindex
function lite_getindex(tb::TapeBatch, k, ks...)
    _ondemand_hardload_diskdepot!(tb)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_getindex(tb, k, ks...)
end

function lite_setindex!(tb::TapeBatch, bl::TapeBatch, k, ks...)
    _ondemand_hardload_diskdepot!(tb)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_setindex!(tb, bl, k, ks...)
end