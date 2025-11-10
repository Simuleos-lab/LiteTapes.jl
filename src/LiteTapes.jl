module LiteTapes

import MassExport

# Write your package code here.
using LiteBlobs
using OrderedCollections
using Random
using UUIDs
using JSON3

#! include .

#! include Core
include("Core/0.types.jl")
include("Core/1.1.TapeRoot.base.jl")
include("Core/1.1.TapeRoot.tape.jl")
include("Core/1.2.TapeBlob.base.jl")
include("Core/1.2.TapeBlob.disk.jl")
include("Core/1.2.TapeBlob.lite.jl")
include("Core/1.2.TapeBlob.tape.jl")
include("Core/1.3.TapeBatch.base.jl")
include("Core/1.3.TapeBatch.disk.jl")
include("Core/1.3.TapeBatch.lite.jl")
include("Core/1.3.TapeBatch.tape.jl")

MassExport.@exportall_words

end