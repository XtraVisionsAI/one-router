## v0.36.1 (2026-12-31)

### Fix

- **ci**: build release binaries against glibc 2.31

## v0.36.0 (2026-11-21)

### Feat

- **api**: GET /v1/key self-query, auth error codes, usage budget_period

## v0.35.1 (2026-11-19)

### Fix

- **security**: audit round 3 — admin throttle, read-only dry-run, stream UTF-8, PTC runner
- **security**: audit round 2 — strict v2 secrets, billing integrity, unit pricing, outbound proxy

## v0.35.0 (2026-11-18)

### Feat

- **security**: hashed master key and provider-wrapped encryption key
- **teams**: teams, concurrency caps, shared rate-limit store, budget precharge (P3)
- **keys**: audit log, budget periods & alerts, key rotation, auth cache, IP allowlists, usage tags (P2)
- **users**: users own API keys; user-level billing, limits, expiry, model allowlists (P1)
- **keys**: stable key_id, hard delete, TPM enforcement, hot-reloaded rate limits (P0)

### Fix

- **security**: full-audit remediation (2026-11)
- **security**: harden credential handling across SSRF, configs, errors, admin auth and releases
- **security**: loopback default bind, authenticated /metrics, constant-time admin key checks

## v0.34.1 (2026-10-25)

### Fix

- **converters**: carry user images through OpenAI<->Anthropic conversion, sniff media type from bytes

## v0.34.0 (2026-10-15)

### Feat

- **bedrock**: make the Mantle request-body guard configurable (bedrock_max_request_mb, default 15)

## v0.33.2 (2026-10-13)

### Fix

- **responses**: fold Codex configuration_update items into top-level reasoning

## v0.33.1 (2026-10-08)

### Fix

- **converters**: sum Anthropic cache tokens into OpenAI prompt_tokens

## v0.33.0 (2026-10-08)

### Feat

- **messages**: per-provider token counting for /v1/messages/count_tokens

### Refactor

- **messages**: extract resolve_request_route + effective_capabilities

## v0.32.0 (2026-10-08)

### Feat

- **server**: configurable request body limit (MAX_BODY_SIZE_MB, default 64)

## v0.31.3 (2026-10-05)

### Fix

- **streaming**: SSE keep-alive + surface mid-stream Bedrock errors

## v0.31.2 (2026-10-04)

### Fix

- **litellm**: resolve import keys directly instead of via the capped browse list

## v0.31.1 (2026-09-29)

### Fix

- **bedrock**: drop reasoning.summary for runtime-host Responses models

## v0.31.0 (2026-09-10)

### Feat

- **schemas**: pass unknown content blocks through and render JSON rejections in Anthropic format

### Fix

- **schemas**: preserve per-message output_config and lift mid-conversation system directives for Bedrock

## v0.30.1 (2026-09-09)

### Fix

- **services**: strip the whole refusal-fallback surface before Bedrock InvokeModel

## v0.30.0 (2026-09-09)

### Feat

- **services**: route Responses API calls to runtime or Mantle host by model id form

### Fix

- **services**: detect gpt-6 and region-prefixed ids as Mantle Responses-only
- **api**: return Cohere-shaped rerank documents and read correct score field
- **converters**: never inject cache_control onto empty text blocks

## v0.29.1 (2026-08-09)

### Fix

- **api**: remove double data: wrapping in Bedrock Claude OpenAI-compat streaming

## v0.29.0 (2026-08-09)

### Feat

- **capabilities**: add tool_use.required_choice for OpenAI backends lacking tool_choice "required"

## v0.28.2 (2026-08-05)

### Fix

- **converters**: serialize Anthropic tool_choice as object and drop it without tools

## v0.28.1 (2026-08-02)

### Fix

- **bedrock**: resolve Mantle SigV4 keys through the SDK credential chain

## v0.28.0 (2026-07-31)

### Feat

- **backends**: per-backend model affinity (wildcard + negation filter)

## v0.27.0 (2026-07-30)

### Feat

- **bedrock**: Mantle Responses support for Responses-only GPT-5.x models

### Perf

- **bedrock**: reuse a shared HTTP client for Mantle requests

## v0.26.0 (2026-07-30)

### Feat

- **admin**: import models from the LiteLLM price table
- **seed**: configurable default-mapping seed mode (off/empty/missing)

## v0.25.1 (2026-07-29)

### Fix

- **admin-ui**: parse capabilities JSON when editing a mapping

## v0.25.0 (2026-07-29)

### Feat

- **reasoning**: thinking support for non-Claude models (Nova 2 / Kimi / GPT)
- **pricing-sync**: import embedding-mode prices from the LiteLLM table

### Fix

- **pricing-sync**: accept bedrock_mantle as a Bedrock namespace provider

## v0.24.0 (2026-07-28)

### Feat

- **admin-ui**: pricing sync UI on mappings page

## v0.23.0 (2026-07-22)

### Feat

- **metrics**: add in-flight gauge, auth-failures counter, build-info
- **bedrock**: map/blocklist/passthrough anthropic-beta header into InvokeModel body
- **responses**: add OpenAI Responses API + Codex compatibility
- **anthropic**: refusal-fallback passthrough (fallback-credit-2026-06-09)
- **pricing**: LiteLLM price-table auto-sync
- **ssrf,failover**: block reserved IP ranges and cool down on 429
- adopt correctness/security/observability improvements from bedrock-proxy analysis

### Fix

- **bedrock,ssrf**: correct defer_loading beta value and reject oversized images
- **metrics,failover**: count error outcomes, test switch logic, document pricing
- **failover**: skip PTC requests and add failover metric

## v0.22.1 (2026-06-13)

### Fix

- **ui**: correct pricing label from "per 1K" to "per 1M"

## v0.22.0 (2026-06-06)

### Feat

- **seed**: add GPT-5.5, Claude Opus 4.7/4.8; remove retired models

### Fix

- **seed**: correct Bedrock model ID for Claude Sonnet 4.6

## v0.21.0 (2026-05-10)

### Feat

- implement web tools, PTC, and bedrock improvements from design doc
- **auth**: HttpOnly cookie session for admin UI, restrict master key to admin-only

## v0.20.1 (2026-05-09)

### Fix

- remove misleading 'restart required' messages from UI
- **web_tools**: inject server tool definitions so model can call them

## v0.20.0 (2026-05-08)

### Feat

- **settings**: add ui_schema field for dynamic admin UI rendering

## v0.19.1 (2026-05-05)

### Fix

- **web_tools**: correct server tool detection and tool_choice serialization

## v0.19.0 (2026-05-02)

### Feat

- **admin-ui**: resolve api_key hashes to display names in usage pages

### Fix

- **streaming**: treat each Bedrock chunk as complete JSON event
- **usage**: extract streaming token counts from JSON type field
- re-enable disabled credential on successful request

## v0.18.0 (2026-04-16)

### Feat

- **admin-ui**: add logo icon to sidebar, login page, and favicon

### Fix

- track usage for all keys including master and ephemeral
- **admin-ui**: inline trend chart legend with card title
- **admin-ui**: move trend chart legend to left to avoid overlap with axis

## v0.17.0 (2026-04-11)

### Feat

- **admin-ui**: redesign dashboard as ops panel and enhance usage analytics
- **usage**: add provider/protocol tracking and multi-dimension analytics

### Fix

- write calculated cost to usage records instead of always 0.0

## v0.16.0 (2026-04-08)

### Feat

- **ptc**: implement continuation support via persistent container attach
- **admin-ui**: add pricing column to model mappings table

## v0.15.0 (2026-04-07)

### Feat

- **admin-ui**: add Update page + fix settings descriptions

### Refactor

- **admin-ui**: replace Update page with version popover

## v0.14.1 (2026-04-07)

### Fix

- replace blocking_read with try_read to avoid panic in async runtime
- **migrations**: fix run.sh exiting after first migration

## v0.14.0 (2026-04-07)

### Feat

- populate model pricing for all 54 seed mappings
- hot-reload backends and settings without restart
- auto-generate MASTER_API_KEY and ENCRYPTION_KEY on first run
- API key hashing with HMAC-SHA256 and middle-mask display
- add CLI argument overrides for configuration

### Fix

- **anthropic**: correct SSE response protocol conformance issues
- **admin**: invalidate model mapping cache on create/update/delete
- **seed**: add -v1 version suffix to all Sonnet 4.6 Bedrock model IDs
- **seed**: add missing dateless model aliases for Claude 4.x family

### Refactor

- move web search/fetch config to system_settings table

## v0.13.0 (2026-04-06)

### Feat

- self-update from GitHub Releases for bare-metal deployments

### Fix

- **bedrock**: remove model field from InvokeModel request body

## v0.12.1 (2026-04-06)

### Feat

- **ptc**: wire PTC service into API layer with sandbox orchestration

### Fix

- clarify anthropic_version injection logic
- **bedrock**: add anthropic_version to InvokeModel request body
- **passthrough**: auto-inject anthropic-version header
- complete remaining 6 items from code review plan
- **sqlite**: add model_mapping index + migration script
- **dynamodb**: add GSI for O(1) name uniqueness lookups
- comprehensive code review fixes across 34 files

## v0.12.0 (2026-04-05)

### Feat

- implement usage tracking for all API handlers (streaming + non-streaming)
- backend service_tier with provider mapping + rename API key service_tier to cost_rate
- unified Service/Pool/BackendInstance architecture
- **admin-ui**: structured backend config form by type
- **admin**: return live health_status from in-memory pool stats
- **admin-ui**: show restart-required hint after settings and backends changes

### Fix

- **admin-ui**: compact backend form layout — group related fields horizontally
- **admin-ui**: pool settings always visible in backend edit form
- **admin**: show per-credential health status instead of per-service aggregate
- **bedrock**: always use CredentialPool even for single backend, preserving real credential info

### Refactor

- **backends**: extract pool settings from encrypted config to separate DB fields
- remove unused health_status and last_health_check from backends
- **bedrock**: remove unused BedrockService::new() single-client constructor

## v0.11.1 (2026-04-05)

### Fix

- **app**: decrypt backend configs at startup before JSON parsing
- apply capability_filter to all /v1/messages paths, remove dead code

## v0.11.0 (2026-04-04)

### Feat

- **chat_completions**: route Claude models to InvokeModel, apply capability filter
- **capabilities**: add per-model capabilities + global policy flags
- **settings**: add rate_limit select setting, load prompt_cache+rate_limit at startup
- **bedrock**: migrate Claude to InvokeModel API, add prompt_cache setting
- **admin-ui**: auto-save select settings on change, remove Save button

### Fix

- **bedrock**: fill empty tool descriptions in Converse path (openai_bedrock.rs)
- **bedrock**: fill empty tool descriptions to satisfy Bedrock min-length constraint
- **admin-ui**: settings page full width layout
- **admin-ui**: widen settings page and NSelect width
- **deploy**: purge ECR PTC cache before pulling to ensure latest image is fetched

### Refactor

- **capabilities**: default all-disabled, use AppState::default_capabilities as fallback

## v0.10.0 (2026-04-03)

### Feat

- **admin-ui**: overhaul admin UI — settings page, key management, usage filters, lint config
- replace feature_flags with system_settings key-value store, migrate default_cache_ttl to DB
- remove user_id from api_keys, enforce name uniqueness, add tpm_limit/cache_ttl to admin API

### Fix

- static asset path prefix and favicon 401 in fallback handler

## v0.9.0 (2026-04-02)

### Feat

- prompt cache TTL extension with API key level override and DEFAULT_CACHE_TTL env var
- **cache-ttl**: add API key level cache_ttl override (highest priority)
- **api**: pass default_cache_ttl to Bedrock convert_request
- **converter**: inject cache TTL into Bedrock additionalModelRequestFields
- **config**: add default_cache_ttl setting from DEFAULT_CACHE_TTL env var
- budget auto-deactivation with monthly reset, reactivation, and budget_history archiving
- **budget**: add budget_history monthly archiving for DynamoDB-friendly history queries
- **auth**: add soft budget pre-check before request execution
- **usage**: lazy monthly budget reset and key reactivation
- **db**: add reset_monthly_budget and reactivate_api_key to all backends
- Bedrock service tier via serviceTier field with auto-fallback retry
- **api**: pass effective service_tier to Bedrock performanceConfig
- **converter**: add tier->performanceConfig mapping in anthropic_bedrock
- **schema**: add service_tier field to MessageRequest
- **bedrock**: add performance_config field to ConverseRequest
- Bedrock OpenAI Compat endpoint (Mantle) for non-Claude models with streaming
- **mantle**: add streaming support for Bedrock OpenAI Compat endpoint
- **bedrock**: add OpenAI compat endpoint support for non-Claude models
- web tool proxy execution (web_search/web_fetch) with streaming support
- **web-tools**: add streaming response support via synthetic SSE conversion
- **api**: integrate WebToolExecutor into handle_bedrock_request
- **web-tools**: wire WebToolExecutor into Settings and AppState
- **web-tools**: implement WebToolExecutor execution loop
- **web-tools**: implement TavilySearchProvider and BraveSearchProvider
- **web-tools**: implement ReqwestFetchProvider with domain filters and HTML stripping
- **web-tools**: add mod.rs with tool detection and split_tools
- **admin-ui**: add colored icons to stat cards in dashboard and usage pages
- **admin-ui**: add mappings, usage, and flags pages
- **admin-ui**: add KeyModal component and keys page
- **admin-ui**: add BackendModal component and backends page
- **admin-ui**: add dashboard page
- **admin-ui**: add layouts, login page, and root redirect
- **admin-ui**: add typed API layer for all resources
- **admin-ui**: add auth store, useApi composable, and route guard
- **admin-ui**: initialize Vue 3 + Vite project scaffold
- **admin**: add GET /backends/:name/config decrypted config endpoint

### Fix

- **bedrock**: use serviceTier in additionalModelRequestFields and add tier fallback retry
- normalize service_tier case and whitespace, add edge case tests
- **bedrock**: warn on empty credentials and add 4MB body size guard for Mantle
- **admin-ui**: show api_key as read-only text in edit modal, not editable input
- **admin-ui**: fix usage filter bar layout — replace NFormItem with inline flex divs
- **admin-ui**: fix invalid carbon icon name toggle -> toggle-on
- **admin-ui**: replace custom nav with NMenu for proper dark theme sidebar
- **admin-ui**: add presetIcons to UnoCSS config for i-carbon-* icons
- **admin-ui**: apply meta-layouts to router and enable Naive UI dark theme
- **admin-ui**: add missing useMessage import from naive-ui in login.vue
- **admin-ui**: use router.push for auth redirect, fix Content-Type on GET, persist version
- **admin-ui**: fix double-hash in useApi 401/403 redirect
- **admin**: improve get_backend_config — flatten match, add audit log, fix error logging
- **deploy**: force start-deployment after update-service to handle latest tag re-deploy
- **deploy**: trigger ECR PTC sync via docker pull instead of batch-get-image polling

### Refactor

- **admin-ui**: extract format utils, add themeOverrides, unify styles, add delete confirm dialogs and empty states

## v0.8.0 (2026-03-27)

### Feat

- **caching**: auto-inject cache_control in openai→anthropic conversions
- **caching**: auto-inject CachePoint in openai→bedrock conversions
- **caching**: populate cache token counts from Bedrock response
- **caching**: cache_control → CachePoint for system messages and tools in anthropic→bedrock
- **caching**: translate cache_control to CachePoint in anthropic→bedrock content blocks

## v0.7.0 (2026-03-26)

### Feat

- **admin**: add Tom Select, Flatpickr, Chart.js, Tippy.js; fix chart resize loop with responsive:false and CSS fixed height
- **admin**: enhance form inputs — focus glow, custom select arrow, readonly/disabled states, JSON auto-format+validate, password show/hide
- split API key name/key columns, add mapping filters, sort mappings by provider+priority+source
- **admin**: elevate UI — Inter font, indigo accent, button glow, sidebar gradient, colored stat cards, zebra table, badge glow
- **admin**: retheme to Slate dark palette — deeper bg, blue primary, modern cards, wider sidebar, focus ring
- **admin**: UX improvements — fonts, contrast, loading states, confirm dialogs, a11y, table scroll, page transitions

### Fix

- **ci**: prevent race condition overwriting latest tag when releases run concurrently

## v0.6.0 (2026-03-26)

### Feat

- **admin**: simplify logo — full one-router in blue
- **admin**: float stat card icons to top-right corner
- **admin**: add icons to stat cards on Dashboard and Usage pages
- **admin**: add Bootstrap Icons via CDN, replace unicode symbols with bi-* icons

### Fix

- **admin**: restore logo-router blue color in auth card
- **admin**: fix logo spacing in auth card, widen auth card to 400px
- **admin**: center sidebar footer version and sign-out button

## v0.5.0 (2026-03-26)

### Feat

- **admin**: support all-key aggregation in usage query — empty api_key returns all records
- **admin**: implement Feature Flags and Usage pages
- **admin**: implement Model Mappings page
- **admin**: implement Backends page
- **admin**: implement auth flow, Dashboard, and API Keys pages
- **admin**: implement HTML shell and CSS design system
- **admin**: register /admin/api/flags and /admin/api/usage routes
- **admin**: add admin usage summary and records handlers
- **admin**: add feature flags list + update handlers
- **admin**: register /admin/api/backends and /admin/api/mappings routes
- **admin**: add model mappings CRUD handlers
- **admin**: add backends CRUD handlers with encryption
- **admin**: register /admin/api/keys routes
- **admin**: add API keys CRUD handlers
- **admin**: register /admin static and /admin/api routes, add status endpoint
- **admin**: add static file embedding via rust-embed
- **admin**: add require_admin_key middleware
- **admin**: add Encryptor to AppState

### Fix

- **usage**: support all-key aggregation in Postgres and DynamoDB implementations
- **admin**: page-content should fill available width
- **admin**: fix auth-gate visible after sign-in due to CSS display overriding hidden
- **admin**: fix modal and app-layout always visible due to CSS display overriding hidden attribute
- **admin**: prevent event listener accumulation on keys page re-render
- **admin**: handle ambiguous key prefix and allow clearing optional fields
- **admin**: avoid double uptime_seconds() call in status handler

## v0.4.0 (2026-03-24)

### Feat

- **usage**: usage query API complete — /v1/usage + /v1/usage/records
- **usage**: register /v1/usage and /v1/usage/records routes
- **usage**: add usage summary and records handlers
- **usage**: implement query_usage_summary for DynamoDB
- **usage**: implement query_usage_summary for Postgres
- **usage**: implement query_usage_summary for SQLite
- **usage**: add query_usage_summary to UsageStore trait
- **usage**: add UsageSummaryRow model

### Fix

- **usage**: require start_time or before_id in records endpoint to prevent unbounded queries

## v0.3.0 (2026-03-17)

### Feat

- add /v1/images/generations endpoint with OpenAI/Bedrock/Gemini support
- add Bedrock embed & rerank support via /v1/embeddings and /v1/rerank

### Fix

- **deploy**: update mode only changes image, preserves existing env vars

## v0.2.0 (2026-03-17)

### Feat

- add full 8-way routing matrix (Anthropic/OpenAI × Bedrock/Gemini/Anthropic/OpenAI)

## v0.12.2 (2026-04-06)

### Feat

- self-update from GitHub Releases for bare-metal deployments

### Fix

- **bedrock**: remove model field from InvokeModel request body

## v0.12.1 (2026-04-06)

### Feat

- **ptc**: wire PTC service into API layer with sandbox orchestration

### Fix

- clarify anthropic_version injection logic
- **bedrock**: add anthropic_version to InvokeModel request body
- **passthrough**: auto-inject anthropic-version header
- complete remaining 6 items from code review plan
- **sqlite**: add model_mapping index + migration script
- **dynamodb**: add GSI for O(1) name uniqueness lookups
- comprehensive code review fixes across 34 files

## v0.12.0 (2026-04-05)

### Feat

- implement usage tracking for all API handlers (streaming + non-streaming)
- backend service_tier with provider mapping + rename API key service_tier to cost_rate
- unified Service/Pool/BackendInstance architecture
- **admin-ui**: structured backend config form by type
- **admin**: return live health_status from in-memory pool stats
- **admin-ui**: show restart-required hint after settings and backends changes

### Fix

- **admin-ui**: compact backend form layout — group related fields horizontally
- **admin-ui**: pool settings always visible in backend edit form
- **admin**: show per-credential health status instead of per-service aggregate
- **bedrock**: always use CredentialPool even for single backend, preserving real credential info

### Refactor

- **backends**: extract pool settings from encrypted config to separate DB fields
- remove unused health_status and last_health_check from backends
- **bedrock**: remove unused BedrockService::new() single-client constructor

## v0.11.1 (2026-04-05)

### Fix

- **app**: decrypt backend configs at startup before JSON parsing
- apply capability_filter to all /v1/messages paths, remove dead code

## v0.11.0 (2026-04-04)

### Feat

- **chat_completions**: route Claude models to InvokeModel, apply capability filter
- **capabilities**: add per-model capabilities + global policy flags
- **settings**: add rate_limit select setting, load prompt_cache+rate_limit at startup
- **bedrock**: migrate Claude to InvokeModel API, add prompt_cache setting
- **admin-ui**: auto-save select settings on change, remove Save button

### Fix

- **bedrock**: fill empty tool descriptions in Converse path (openai_bedrock.rs)
- **bedrock**: fill empty tool descriptions to satisfy Bedrock min-length constraint
- **admin-ui**: settings page full width layout
- **admin-ui**: widen settings page and NSelect width
- **deploy**: purge ECR PTC cache before pulling to ensure latest image is fetched

### Refactor

- **capabilities**: default all-disabled, use AppState::default_capabilities as fallback

## v0.10.0 (2026-04-03)

### Feat

- **admin-ui**: overhaul admin UI — settings page, key management, usage filters, lint config
- replace feature_flags with system_settings key-value store, migrate default_cache_ttl to DB
- remove user_id from api_keys, enforce name uniqueness, add tpm_limit/cache_ttl to admin API

### Fix

- static asset path prefix and favicon 401 in fallback handler

## v0.9.0 (2026-04-02)

### Feat

- prompt cache TTL extension with API key level override and DEFAULT_CACHE_TTL env var
- **cache-ttl**: add API key level cache_ttl override (highest priority)
- **api**: pass default_cache_ttl to Bedrock convert_request
- **converter**: inject cache TTL into Bedrock additionalModelRequestFields
- **config**: add default_cache_ttl setting from DEFAULT_CACHE_TTL env var
- budget auto-deactivation with monthly reset, reactivation, and budget_history archiving
- **budget**: add budget_history monthly archiving for DynamoDB-friendly history queries
- **auth**: add soft budget pre-check before request execution
- **usage**: lazy monthly budget reset and key reactivation
- **db**: add reset_monthly_budget and reactivate_api_key to all backends
- Bedrock service tier via serviceTier field with auto-fallback retry
- **api**: pass effective service_tier to Bedrock performanceConfig
- **converter**: add tier->performanceConfig mapping in anthropic_bedrock
- **schema**: add service_tier field to MessageRequest
- **bedrock**: add performance_config field to ConverseRequest
- Bedrock OpenAI Compat endpoint (Mantle) for non-Claude models with streaming
- **mantle**: add streaming support for Bedrock OpenAI Compat endpoint
- **bedrock**: add OpenAI compat endpoint support for non-Claude models
- web tool proxy execution (web_search/web_fetch) with streaming support
- **web-tools**: add streaming response support via synthetic SSE conversion
- **api**: integrate WebToolExecutor into handle_bedrock_request
- **web-tools**: wire WebToolExecutor into Settings and AppState
- **web-tools**: implement WebToolExecutor execution loop
- **web-tools**: implement TavilySearchProvider and BraveSearchProvider
- **web-tools**: implement ReqwestFetchProvider with domain filters and HTML stripping
- **web-tools**: add mod.rs with tool detection and split_tools
- **admin-ui**: add colored icons to stat cards in dashboard and usage pages
- **admin-ui**: add mappings, usage, and flags pages
- **admin-ui**: add KeyModal component and keys page
- **admin-ui**: add BackendModal component and backends page
- **admin-ui**: add dashboard page
- **admin-ui**: add layouts, login page, and root redirect
- **admin-ui**: add typed API layer for all resources
- **admin-ui**: add auth store, useApi composable, and route guard
- **admin-ui**: initialize Vue 3 + Vite project scaffold
- **admin**: add GET /backends/:name/config decrypted config endpoint

### Fix

- **bedrock**: use serviceTier in additionalModelRequestFields and add tier fallback retry
- normalize service_tier case and whitespace, add edge case tests
- **bedrock**: warn on empty credentials and add 4MB body size guard for Mantle
- **admin-ui**: show api_key as read-only text in edit modal, not editable input
- **admin-ui**: fix usage filter bar layout — replace NFormItem with inline flex divs
- **admin-ui**: fix invalid carbon icon name toggle -> toggle-on
- **admin-ui**: replace custom nav with NMenu for proper dark theme sidebar
- **admin-ui**: add presetIcons to UnoCSS config for i-carbon-* icons
- **admin-ui**: apply meta-layouts to router and enable Naive UI dark theme
- **admin-ui**: add missing useMessage import from naive-ui in login.vue
- **admin-ui**: use router.push for auth redirect, fix Content-Type on GET, persist version
- **admin-ui**: fix double-hash in useApi 401/403 redirect
- **admin**: improve get_backend_config — flatten match, add audit log, fix error logging
- **deploy**: force start-deployment after update-service to handle latest tag re-deploy
- **deploy**: trigger ECR PTC sync via docker pull instead of batch-get-image polling

### Refactor

- **admin-ui**: extract format utils, add themeOverrides, unify styles, add delete confirm dialogs and empty states

## v0.8.0 (2026-03-27)

### Feat

- **caching**: auto-inject cache_control in openai→anthropic conversions
- **caching**: auto-inject CachePoint in openai→bedrock conversions
- **caching**: populate cache token counts from Bedrock response
- **caching**: cache_control → CachePoint for system messages and tools in anthropic→bedrock
- **caching**: translate cache_control to CachePoint in anthropic→bedrock content blocks

## v0.7.0 (2026-03-26)

### Feat

- **admin**: add Tom Select, Flatpickr, Chart.js, Tippy.js; fix chart resize loop with responsive:false and CSS fixed height
- **admin**: enhance form inputs — focus glow, custom select arrow, readonly/disabled states, JSON auto-format+validate, password show/hide
- split API key name/key columns, add mapping filters, sort mappings by provider+priority+source
- **admin**: elevate UI — Inter font, indigo accent, button glow, sidebar gradient, colored stat cards, zebra table, badge glow
- **admin**: retheme to Slate dark palette — deeper bg, blue primary, modern cards, wider sidebar, focus ring
- **admin**: UX improvements — fonts, contrast, loading states, confirm dialogs, a11y, table scroll, page transitions

### Fix

- **ci**: prevent race condition overwriting latest tag when releases run concurrently

## v0.6.0 (2026-03-26)

### Feat

- **admin**: simplify logo — full one-router in blue
- **admin**: float stat card icons to top-right corner
- **admin**: add icons to stat cards on Dashboard and Usage pages
- **admin**: add Bootstrap Icons via CDN, replace unicode symbols with bi-* icons

### Fix

- **admin**: restore logo-router blue color in auth card
- **admin**: fix logo spacing in auth card, widen auth card to 400px
- **admin**: center sidebar footer version and sign-out button

## v0.5.0 (2026-03-26)

### Feat

- **admin**: support all-key aggregation in usage query — empty api_key returns all records
- **admin**: implement Feature Flags and Usage pages
- **admin**: implement Model Mappings page
- **admin**: implement Backends page
- **admin**: implement auth flow, Dashboard, and API Keys pages
- **admin**: implement HTML shell and CSS design system
- **admin**: register /admin/api/flags and /admin/api/usage routes
- **admin**: add admin usage summary and records handlers
- **admin**: add feature flags list + update handlers
- **admin**: register /admin/api/backends and /admin/api/mappings routes
- **admin**: add model mappings CRUD handlers
- **admin**: add backends CRUD handlers with encryption
- **admin**: register /admin/api/keys routes
- **admin**: add API keys CRUD handlers
- **admin**: register /admin static and /admin/api routes, add status endpoint
- **admin**: add static file embedding via rust-embed
- **admin**: add require_admin_key middleware
- **admin**: add Encryptor to AppState

### Fix

- **usage**: support all-key aggregation in Postgres and DynamoDB implementations
- **admin**: page-content should fill available width
- **admin**: fix auth-gate visible after sign-in due to CSS display overriding hidden
- **admin**: fix modal and app-layout always visible due to CSS display overriding hidden attribute
- **admin**: prevent event listener accumulation on keys page re-render
- **admin**: handle ambiguous key prefix and allow clearing optional fields
- **admin**: avoid double uptime_seconds() call in status handler

## v0.4.0 (2026-03-24)

### Feat

- **usage**: usage query API complete — /v1/usage + /v1/usage/records
- **usage**: register /v1/usage and /v1/usage/records routes
- **usage**: add usage summary and records handlers
- **usage**: implement query_usage_summary for DynamoDB
- **usage**: implement query_usage_summary for Postgres
- **usage**: implement query_usage_summary for SQLite
- **usage**: add query_usage_summary to UsageStore trait
- **usage**: add UsageSummaryRow model

### Fix

- **usage**: require start_time or before_id in records endpoint to prevent unbounded queries

## v0.3.0 (2026-03-17)

### Feat

- add /v1/images/generations endpoint with OpenAI/Bedrock/Gemini support
- add Bedrock embed & rerank support via /v1/embeddings and /v1/rerank

### Fix

- **deploy**: update mode only changes image, preserves existing env vars

## v0.2.0 (2026-03-17)

### Feat

- add full 8-way routing matrix (Anthropic/OpenAI × Bedrock/Gemini/Anthropic/OpenAI)

## v0.1.2 (2026-03-16)

### Fix

- update Bedrock model IDs to use global. prefix and improve ECR PTC setup

## v0.1.1 (2026-03-16)

### Fix

- unify backend config parsing and fix interactive input handling

## v0.1.0 (2026-03-16)

### Feat

- init commit
