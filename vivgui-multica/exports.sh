# These must never change: they unlock the database, sign sessions and encrypt
# stored Git tokens.
export APP_VIVGUI_MULTICA_POSTGRES_PASSWORD="$(derive_entropy "${app_entropy_identifier}-postgres-password")"
export APP_VIVGUI_MULTICA_JWT_SECRET="$(derive_entropy "${app_entropy_identifier}-jwt-secret")"

# Multica expects this one as 32 bytes in base64; derive_entropy returns them in hex.
export APP_VIVGUI_MULTICA_VCS_SECRET_KEY="$(
  printf '%b' "$(derive_entropy "${app_entropy_identifier}-vcs-secret-key" | sed 's/../\\x&/g')" | base64 | tr -d '\n'
)"
