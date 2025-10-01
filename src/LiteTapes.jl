module LiteTapes

import MassExport

# Write your package code here.
using LiteBlobs
using OrderedCollections
using Random
using UUIDs

#! include .

#! include Core
include("Core/0.types.jl")
include("Core/1.0.base.jl")
include("Core/1.1.TapeRoot.base.jl")
include("Core/1.1.TapeRoot.tape.jl")
include("Core/1.2.TapeBatch.base.jl")
include("Core/1.2.TapeBatch.tape.jl")
include("Core/1.2.TapeBlob.base.jl")
include("Core/1.2.TapeBlob.tape.jl")

MassExport.@exportall_words

end