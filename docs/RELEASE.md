# Release and distribution process

## Current distribution

The repository currently distributes source only. GitHub source ZIPs are not installers. No versioned compiled executable, signed installer, official binary release, license grant or independent security certification is claimed.

## Update a Windows source checkout

Exit PulseClick before applying a source update. Reopen the AutoHotkey v2 source from the same checkout using the README instructions when the update succeeds. The updater does not run PulseClick or send any keystrokes.

Run these from the project folder. The first command checks the official GitHub repository. The second applies a fast-forward to a clean `main` checkout.

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/update-source.ps1
powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/update-source.ps1 -Apply
```

Keep a normal Git clone for source updates. If you use a downloaded ZIP, get a fresh source copy and move your own settings and data using this project's backup instructions.

## Release gates

- Review the exact source commit and dependency versions.
- Confirm distribution rights and select a license with the project owner. Do not select a license on the owner's behalf.
- Pass syntax validation and all scheduler regression assertions.
- Complete the manual Windows acceptance matrix, including actual Enter and NumpadEnter delivery, focus rejection, cancellation and sleep/resume.
- Verify only approved public source and synthetic screenshots are included. Do not package the full historical archive.
- If packaging is approved, verify compiler provenance and redistribution terms, build on a clean Windows environment, and test the resulting artifact as a standard user.
- Generate SHA-256 checksums for the exact distributed files; document the signing status honestly.
- Verify install/start/exit/removal steps on the intended Windows configurations.
- Record test results, limitations, version and commit in the release notes. Review screenshots for private content.
- Publish the versioned release only after the preceding gates are met.

## Release note template

- Version and source commit
- Included functionality and excluded modules
- Windows and runtime test configuration
- Automated and manual test evidence
- Known limitations and unresolved defects
- Artifact filenames, checksums and signing status
- Installation, verification and removal
- License and third-party notices

No compiled release is created merely by adding this document.
