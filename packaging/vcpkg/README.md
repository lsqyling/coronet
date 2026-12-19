# vcpkg port for coronet

This directory contains the vcpkg port definition for coronet.  It is kept in
the upstream repository so that each coronet release can update the port in
the same commit as the version bump.

The port is named `lsqyling-coronet` rather than `coronet` to satisfy the
vcpkg port naming policy: "coronet" is a common word and is already used by
other C++ projects, so the name follows the `<GitHub owner>-<repository>`
form.

## Use as an overlay port

Until the port is accepted into the official vcpkg registry, install it
directly from this repository:

```bash
vcpkg install lsqyling-coronet --overlay-ports=packaging/vcpkg/ports
```

or, inside a manifest project (`vcpkg-configuration.json`):

```json
{
  "overlay-ports": ["./path/to/coronet/packaging/vcpkg/ports"]
}
```

Consume it from CMake with:

```cmake
find_package(coronet CONFIG REQUIRED)
target_link_libraries(app PRIVATE coronet::coronet)
```

## Layout

| File | Purpose |
|------|---------|
| `ports/lsqyling-coronet/vcpkg.json` | Port manifest (version, features, dependencies) |
| `ports/lsqyling-coronet/portfile.cmake` | Build and install recipe |
| `versions/l-/lsqyling-coronet.json` | Version database entry for the port |

## Submit to the official vcpkg registry

1. Fork [`microsoft/vcpkg`](https://github.com/microsoft/vcpkg) and clone your
   fork.
2. Copy `ports/lsqyling-coronet/` to `ports/lsqyling-coronet/` and
   `versions/l-/lsqyling-coronet.json` to
   `versions/l-/lsqyling-coronet.json` in the clone.
3. Regenerate the version database entry (this also updates
   `versions/baseline.json`):

   ```bash
   ./vcpkg x-add-version lsqyling-coronet --overwrite-version
   ```

4. Commit the new port, version entry and baseline update, push to your fork,
   and open a pull request against `microsoft/vcpkg`.

## Updating for a new coronet release

1. Tag the release (for example `v1.0.1`).
2. Update `version-semver` in `ports/lsqyling-coronet/vcpkg.json`.
3. Replace `SHA512` in `ports/lsqyling-coronet/portfile.cmake` with the SHA512 of
   `https://github.com/lsqyling/coronet/archive/refs/tags/v1.0.1.tar.gz`:

   ```bash
   curl -L -o coronet.tar.gz \
     https://github.com/lsqyling/coronet/archive/refs/tags/v1.0.1.tar.gz
   sha512sum coronet.tar.gz
   ```

4. Regenerate `versions/l-/lsqyling-coronet.json` with
   `./vcpkg x-add-version lsqyling-coronet --overwrite-version`.
