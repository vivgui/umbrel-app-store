# These must never change: they unlock the database, sign sessions and encrypt
# saved passwords and API keys. BookOrbit expects the *_KEY values as 64 hex
# characters, which is what derive_entropy returns.
export APP_VIVGUI_BOOKORBIT_POSTGRES_PASSWORD="$(derive_entropy "${app_entropy_identifier}-postgres-password")"
export APP_VIVGUI_BOOKORBIT_JWT_SECRET="$(derive_entropy "${app_entropy_identifier}-jwt-secret")"
export APP_VIVGUI_BOOKORBIT_EMAIL_KEY="$(derive_entropy "${app_entropy_identifier}-email-key")"
export APP_VIVGUI_BOOKORBIT_MIGRATION_KEY="$(derive_entropy "${app_entropy_identifier}-migration-key")"
export APP_VIVGUI_BOOKORBIT_BOOK_REQUEST_KEY="$(derive_entropy "${app_entropy_identifier}-book-request-key")"
export APP_VIVGUI_BOOKORBIT_AI_KEY="$(derive_entropy "${app_entropy_identifier}-ai-key")"
export APP_VIVGUI_BOOKORBIT_NOTIFICATION_KEY="$(derive_entropy "${app_entropy_identifier}-notification-key")"
