# Windows (Git Bash / MSYS / Cygwin) specific configuration.
# Imported from bash-config.sh only when IS_WINDOWS=true.

# Make `ln -s` create real Windows symlinks instead of copying files.
# Requires Developer Mode (or admin privileges).
export MSYS=winsymlinks:nativestrict
