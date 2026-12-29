# yellowbox-fake-gcs

Yellowbox service that runs a fake Google Cloud Storage server ([fake-gcs-server](https://github.com/fsouza/fake-gcs-server)) in Docker for black-box tests. Derived from [Yellowbox](https://github.com/biocatchltd/yellowbox) (`yellowbox.extras.fake_gcs`).

## Installation

```bash
pip install yellowbox-fake-gcs
```

Python 3.14 or later is required. Docker is required to run the service.

## Usage

```python
from google.auth.credentials import AnonymousCredentials
from google.cloud import storage
from yellowbox.clients import docker_client

from yellowbox_fake_gcs import FakeGoogleCloudStorage


def test_black_box(monkeypatch):
    with docker_client() as client, FakeGoogleCloudStorage.run(client, scheme="http") as gcs:
        monkeypatch.setenv("STORAGE_EMULATOR_HOST", gcs.local_url())
        gcs.create_bucket("my-bucket")

        storage_client = storage.Client(credentials=AnonymousCredentials(), project="test")
        blob = storage_client.bucket("my-bucket").blob("a/b/c")
        blob.upload_from_string("hello")
        assert blob.download_as_bytes() == b"hello"
```

Use `local_url()` to connect from the host, `container_url(alias)` from a container on the same network, and `host_url()` from a container through the Docker host.

## License

MIT. See [LICENSE](LICENSE).
