# tapeblob
# - one single entry point to disk
#   - create -> push!(batch, blob) -> commit!(batch)
# - load data on demand, no at obj construction
# - uses

# Load from disk only if depot is empty
# - at data request, eg: getindex(blob, "A")
#   - or an explicit diskload!(blob)
# - this will overwrite
# - have a copy version too
#    - diskcopy(blob) -> Dict
#       - a new copy of the disk
#    - Useful for mergins

# No random access at base level
# later, an index can be implemented
# the batch is think to be iterated serialy
# it is an array

# Data in one place 
# better reload that have duplications on runtime
# objects are just views

function tapeblob(
        parent::TapeBatch, 
        objkey = string(uuid4())
    )
    
    bl = TapeBlob(parent, LiteBlob())

    # process __blobmeta__
    mt = __blobmeta__!(bl)
    mt["objkey"] = objkey

    return bl
end
