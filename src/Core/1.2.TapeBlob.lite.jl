## .- .- .. . .. . - - -  - . - .. --. .- -..- -
# MARK: lite interface
# Overwrite base methods to include disk handling

import LiteBlobs.lite_push!
function LiteBlobs.lite_push!(bl::TapeBlob, val::Any)
    _ondemand_hardload_diskdepot!(bl)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_push!(bl, val)
end

import LiteBlobs.lite_getindex
function lite_getindex(bl::TapeBlob, k, ks...)
    _ondemand_hardload_diskdepot!(bl)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_getindex(bl, k, ks...)
end

function lite_setindex!(bl::TapeBlob, val::Any, k, ks...)
    _ondemand_hardload_diskdepot!(bl)
    # call Abstract base LiteBlobs
    LiteBlobs._lite_setindex!(bl, val, k, ks...)
end