# abstract type AbstractTapeBatch <: AbstractBlobArray end
# abstract type AbstractTapeBlob <: AbstractLiteBlob end


# DESIGN
# The main goal of the Tape is to 
# handdle the disk-ram interaction
# 

# Just the root of the tapeTree
struct TapeRoot
    path::String
    extras::Dict{String, Any}
end

# The tape is stored on batched of blobs
# - This is conveniant for efficient loading
struct TapeBatch <: AbstractBlobArray
    parent::TapeRoot
    path::String
    depot::LiteBlobArray    # raw data
end

# A wrapper of the blob::Dict data
# - I can them dispatch to the Tapes interfaces
struct TapeBlob <: AbstractLiteBlob
    parent::TapeBatch
    depot::LiteBlob         # raw data
end

