# example-workflow

A small Python example that splits a string into words, sorts them
alphabetically without regard to case, and writes the result to a file. It uses
only the Python standard library.

## Run

```sh
python process_data.py "pear apple Banana" sorted.txt
```

The output file contains `apple Banana pear` on one line. The original spelling
of each word is kept.

## Run with Docker

```sh
docker build -t word-sorter .

docker run --rm -v "$PWD:/output" word-sorter word-sorter "pear apple Banana" /output/sorted.txt
```

The sorted result is written to `sorted.txt` in the current directory. The
image has no entry point: the command `word-sorter` is given explicitly, as
the CWL `baseCommand` does.

The checked-in CWL files use `<owner>` as a placeholder for the GitHub
repository owner. Replace it with the owner from your repository before running
them directly. Tagged releases substitute the owner automatically.

Published images: `ghcr.io/<owner>/example-workflow` (tags `X.Y.Z`, `edge`
for `main`, `sha-<commit>`), with SBOM, SLSA provenance and a cosign
signature. Verify an image with:

```sh
OWNER=your-github-owner TAG=0.1.0 gh attestation verify "oci://ghcr.io/${OWNER}/example-workflow:${TAG}" --owner "$OWNER"
```

## Run with CWL

```sh
cwltool tool.cwl#word_sorter --text "pear apple Banana"
cwltool workflow.cwl#word_sorter_pipeline --text "pear apple Banana"
```

Releases (tags `vX.Y.Z`) attach `tool.X.Y.Z.cwl` and `workflow.X.Y.Z.cwl`
with the image pinned by digest: deploy those on an OGC API - Processes
server.
