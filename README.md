# LiteTapes

LiteTapes is a Julia library built on top of **LiteBlobs** to manage blob-based data stored on disk in a structured way. It introduces a hierarchical tape design with clear separation between root storage, batched blobs, and individual blob objects. The focus is on handling disk–RAM interactions efficiently while keeping a minimal and explicit interface.

---

## Overview

LiteTapes organizes data into three core levels:

1. **TapeRoot**  
   The base of the tape tree. It points to a directory on disk where all batches are stored.

2. **TapeBatch**  
   A collection of blobs stored together in a `.jsonl` file. Each batch represents a single entry point for writing or reading groups of blobs.

3. **TapeBlob**  
   A wrapper over raw `LiteBlob` data, identified by a unique `objkey`. This is the atomic data element.

The library reuses interfaces from LiteBlobs to access data, extras, and metadata.

---

## Design Features

### 1. Disk–RAM Interaction
- TapeRoot represents a filesystem location.
- TapeBatch abstracts batch files stored as `.jsonl`.
- TapeBlob instances are lightweight “views” of on-disk blobs.
- Data is loaded on demand rather than at construction. Reloading is preferred over caching duplicates.

### 2. Single Entry Points
- New objects are created via constructors rather than manually.
- `tapebatch(parent, name)` creates or references a batch under a root.
- `tapeblob(parent, objkey)` generates an individual blob within a batch.
- `push!` and `commit!` logic (where implemented) ensure consistent disk writes.

### 3. Metadata and Identification
- Blobs carry a metadata dictionary (`__blobmeta__`) that includes `objkey`.
- Object IDs are automatically generated via `uuid4()` if not provided.

### 4. Batch File Structure
- Batch files end with `.jsonl` to standardize naming.
- Names are cleaned and enforced to ensure consistent paths.
- Batch are named using the creation time and a id hash
- The id hash (`__batchmeta__`, `objkey`) most be store on the batch file...
- A content hash can also be added, signing the last write
- the masking hash technic can be used.
- Underlying data is stored in a `LiteBlobArray`.

### 5. Separation of Responsibilities
- TapeRoot: Stores configuration and parent path.
- TapeBatch: Manages grouping and file naming.
- TapeBlob: Encapsulates a single blob’s data and metadata.

---

## Basic Usage Example

```julia
using LiteTapes
using UUIDs

# Create or specify a root directory
rt = taperoot("/path/to/storage")

# Create a batch
batch_id = string(uuid4())
bt = tapebatch(rt, batch_id)

# Create a blob in the batch
blob = tapeblob(bt)
blob["A"] = 1

# Store it in the batch
push!(bt, blob)

# Write to file
commit!(bt)
