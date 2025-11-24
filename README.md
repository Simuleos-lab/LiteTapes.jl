# LiteTapes

LiteTapes is a Julia library built on top of **LiteRecords** to manage blob-based data stored on disk in a structured way. It introduces a hierarchical tape design with clear separation between root storage, batched records, and individual record objects. The focus is on handling disk–RAM interactions efficiently while keeping a minimal and explicit interface.

---

## Overview

LiteTapes organizes data into three core levels:

1. **LiteTapeLib**  
   The base of the tape tree. It points to a directory on disk where all batches are stored.

2. **LiteTapeSegment**  
   A collection of records stored together in a `.jsonl` file. Each batch represents a single entry point for writing or reading groups of records.

3. **LiteTapeRecord**  
   A wrapper over raw `LiteRecord` data, identified by a unique `objkey`. This is the atomic data element.

The library reuses interfaces from LiteRecords to access data, extras, and metadata.

---

## Design Features

### 1. Disk–RAM Interaction
- LiteTapeLib represents a filesystem location.
- LiteTapeSegment abstracts batch files stored as `.jsonl`.
- LiteTapeRecord instances are lightweight “views” of on-disk records.
- Data is loaded on demand rather than at construction. Reloading is preferred over caching duplicates.

### 2. Single Entry Points
- New objects are created via constructors rather than manually.
- `LiteTapeSegment(parent, name)` creates or references a batch under a root.
- `LiteTapeRecord(parent, objkey)` generates an individual blob within a batch.
- `push!` and `commit!` logic (where implemented) ensure consistent disk writes.

### 3. Metadata and Identification
- Records carry a metadata dictionary (`__literecord_meta__`) that includes `objkey`. #OPTIONAL
- Object IDs are automatically generated via `uuid4()` if not provided.

### 4. Batch File Structure
- Batch files end with `.jsonl` to standardize naming.
- Names are cleaned and enforced to ensure consistent paths.
- Batch are named using the creation time and a id hash
- The id hash (`__batchmeta__`, `objkey`) most be store on the batch file...
- A content hash can also be added, signing the last write
- the masking hash technic can be used.
- Underlying data is stored in a `LiteRecordArray`.

### 5. Separation of Responsibilities
- LiteTapeLib: Stores configuration and parent path.
- LiteTapeSegment: Manages grouping and file naming.
- LiteTapeRecord: Encapsulates a single blob’s data and metadata.

---

## Basic Usage Example

```julia
using LiteTapes
using UUIDs

# Create or specify a root directory
rt = LiteTapeLib("/path/to/storage")

# Create a batch
batch_id = string(uuid4())
bt = LiteTapeSegment(rt, batch_id)

# Create a blob in the batch
blob = LiteTapeRecord(bt)
blob["A"] = 1

# Store it in the batch
push!(bt, blob)

# Write to file
commit!(bt)
