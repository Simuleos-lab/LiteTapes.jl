# abstract type AbstractTapeBatch <: AbstractBlobArray end
# abstract type AbstractTapeBlob <: AbstractLiteBlob end

# DESIGN
# The main goal of the Tape is to 
# handdle the disk-ram interaction
# And set a define herarchy

# Just the root of the tapeTree
struct TapeRoot <: AbstractLiteObj
    path::String
    __extras__::Dict{String, Any}
end

# The tape is stored on batched of blobs
# - This is conveniant for efficient loading
struct TapeBatch{T<:AbstractLiteBlob} <: AbstractBlobArray
    parent::TapeRoot
    path::String
    depot::LiteBlobArray{T}   # raw data
end

# A wrapper of the blob::Dict data
# - I can them dispatch to the Tapes interfaces
struct TapeBlob <: AbstractLiteBlob
    parent::TapeBatch
    depot::LiteBlob      # raw data
end

# Be close to data
# - All this objects are cheap wrapers
# - The data is stored raw
# - the wrapers are created on demand
# - you can collect them yourself if convenient

