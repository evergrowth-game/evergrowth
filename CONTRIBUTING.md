# Contributing

## Preparing a release

Create releases from the intended commit on `main`.

1. Review the changes since the previous release and prepare concise release notes grouped by feature area.
2. Confirm the GitHub Actions workflow passes. The workflow checks ContentDB metadata, rejects legacy mod metadata files, checks that the source archive is under 100 MB, and runs smoke tests with Minetest 5.9.0, Minetest 5.10.0, and Luanti `master`.
3. Create an annotated version tag on the release commit. Use a short summary followed by release note bullets:

   ```bash
   git switch main
   git pull --ff-only
   git tag -a vX.Y.Z -m "Release vX.Y.Z: Short Summary" \
     -m "- Describe a major change." \
     -m "- Describe another change."
   git push origin vX.Y.Z
   ```

4. Build the ZIP from the tag so the asset matches the released source:

   ```bash
   ./utils/package_release.sh vX.Y.Z
   ```

   This creates `evergrowth-vX.Y.Z.zip` in the repository root.
5. Create a GitHub release for the tag. Format the title as `vX.Y.Z: Short Summary`, use the release notes prepared in step 1, and attach `evergrowth-vX.Y.Z.zip`.

For example, release `v3.0.0` used the title `v3.0.0: Space Exploration` and asset `evergrowth-v3.0.0.zip`.
