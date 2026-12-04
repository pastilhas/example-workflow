FROM python:3.12-slim

COPY process_data.py /app/process_data.py

# Command on the PATH, used as CWL baseCommand. No ENTRYPOINT: CWL runners
# differ on it (cwltool appends the command line to the ENTRYPOINT, Kubernetes
# runners such as Calrissian replace it), so the command must be explicit.
RUN printf '#!/bin/sh\nexec python /app/process_data.py "$@"\n' > /usr/local/bin/word-sorter \
 && chmod 0755 /usr/local/bin/word-sorter

CMD ["word-sorter", "--help"]
