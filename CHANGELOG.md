# Changelog

## 3.1 (build 7)

- Edit task names, types, due dates and recurrence without changing task IDs.
- Postpone unfinished tasks by one day; overdue tasks move to tomorrow and retain their time.
- Delete an individual task after confirmation. Task actions are available by holding a task row.
- Adapt the plant grid to available width and correct plant image hit testing and detail navigation on iPad.
- Localize new task actions and recurrence text in Polish with English fallback.
- Declare use of exempt OS networking encryption and update the weather client version.
- Make weather an explicit opt-in with a revocable setting, provider logging disclosure and corrected privacy policy/manifest. Mark climate zones as estimates.

Validation: simulator build, regression executable, 77 photo checks, and iPad UI checks of detail navigation, task creation, editing and postponement.


## 3.0 (build 4) — MET Norway weather

- Replace the WeatherKit dependency with live MET Norway Locationforecast data for device or manual locations; no API key or Apple weather entitlement required.
- Coalesce simultaneous requests, round coordinates to four decimals, respect cache expiry and Retry-After, and avoid fabricated values when data is unavailable.
- Display MET Norway attribution, CC BY 4.0, model update time and location-data disclosure.
- Fix forecast weekday labels when the garden and phone use different time zones.
- Validate a real provider fixture, missing fields, stale forecasts, unit conversion, cache behaviour, concurrent requests and throttling.

## 3.0 — 2026-10-17

- Unify main screens, navigation destinations and forms with the green home gradient and a dark color scheme.
- Add manual city search and coordinate entry, persist the chosen location, retain coordinates when reverse geocoding fails, and handle denied location access.
- Apply the selected language to native date controls and right-to-left layout; add Polish translations for plant details and forms.
- Expand the offline catalog to 77 plants with bundled photos and credits for the 10 newly added images.
- Persist tasks, completion and recurrence; implement editable plant notes.
- Replace fabricated weather and fixed dashboard recommendations with actual data or an unavailable state.
- Fix calendar year navigation, frost-week dates, temperature units and custom-plant filters.
- Re-read active StoreKit entitlements on transaction updates, including revocations.

Validation: iOS Simulator build, regression checks in `Checks/run-regressions.sh`, catalog/image checks in `Checks/check-catalog.py`, and simulator checks of GPS, manual city selection and English/Polish language switching.

Known limitations: climate estimates still use simplified rules; full notification scheduling and multi-garden membership need implementation; several secondary strings fall back to English in languages other than Polish; WeatherKit and StoreKit require production-account testing. This update does not claim full App Store submission readiness.
