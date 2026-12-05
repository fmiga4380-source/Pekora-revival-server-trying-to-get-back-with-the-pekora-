FROM python:3.12-slim

WORKDIR /source
COPY . /source

RUN python -c "import glob,zipfile; z=glob.glob('/source/*.zip'); assert len(z)==1, 'Expected exactly one ZIP file'; zipfile.ZipFile(z[0]).extractall('/app')"

WORKDIR /app/corene_backend

RUN pip install --no-cache-dir -r requirements.txt

ENV PORT=10000

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT}"]