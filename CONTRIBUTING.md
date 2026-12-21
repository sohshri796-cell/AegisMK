# Guidelines for contributing

Please follow these guidelines to keep development consistent and maintainable.

* Create an issue for significant changes before starting implementation. Small fixes and documentation corrections may be submitted directly through a pull request.
* All changes should be submitted through pull requests. 
* Direct commits to the main branch are not permitted.
*Make sure to add proper descriptions to your commit so that others can understand whats coming.
* Include relevant documentation updates alongside code changes.
* Every commit should be working without any dependency on future commits.
* Mention specifically if your change is tested on actual hardware.
* Build and test your code before creating a PR.

## Development environment

Ubuntu/Debian is the preferred development environment.

The project uses a cross-compilation toolchain targeting ARMv7-A.

## Branch

Create a separate branch for each feature, fix, or documentation change.

Suggested naming conventions:

* feature/
* fix/
* docs/

## Commit Message

```
<area>: short summary for the change
<description of whats done>

<Sign off>

```

Each commit should leave the repository in a buildable and understandable state without depending on future commits.

## Areas

* `Kernel` - Kernel functionality
* `Drivers` - Device drivers
* `Arch` - Architecture-specific code
* `Docs` - Documentation
* `Tests` - Testing
* `Linker` - Linker scripts
* `Boot` - Boot process
* `Build` - Build system
* `General` - General changes

## Code Format

Please use the format specified in the the `.clang-format` for the code you write.

To apply clang-format to a file:
```
clang-format -i <file-name.c>
```
To check formatting without modifying files:
```
clang-format --dry-run --Werror <file-name.c>
```

if clang-format is not installed:
On Ubuntu/Debian:
```
sudo apt install clang-format  
```