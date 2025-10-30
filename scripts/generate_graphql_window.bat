@echo off
setlocal enabledelayedexpansion

echo Starting GraphQL code generation for all modules...
echo.

set modules=notification_page manage_subscription_page profile_page settings_page payment_page analytics_page

for %%m in (%modules%) do (
    echo.
    echo Generating code for %%m...
    
    REM Check if required files exist
    set schema_file=lib\features\%%m\graphql_schema\schema.graphql
    set queries_dir=lib\features\%%m\graphql\queries
    
    if not exist "!schema_file!" (
        echo   Warning: !schema_file! not found, skipping...
        goto :continue
    )
    
    if not exist "!queries_dir!\*.graphql" (
        echo   Warning: No .graphql files in !queries_dir!, skipping...
        goto :continue
    )
    
    REM Remove old generated file
    set generated_file=lib\features\%%m\graphql\graphql_api.graphql.dart
    if exist "!generated_file!" (
        del "!generated_file!"
        echo   Removed old generated file
    )
    
    REM Create build.yaml with sources restriction
    (
        echo targets:
        echo   $default:
        echo     sources:
        echo       - lib/features/%%m/**
        echo       - $package$
        echo     builders:
        echo       graphql_codegen:
        echo         options:
        echo           schema: lib/features/%%m/graphql_schema/schema.graphql
        echo           queries_glob: lib/features/%%m/graphql/queries/*.graphql
        echo           output: lib/features/%%m/graphql/graphql_api.graphql.dart
        echo           add_json_serializable: true
        echo           generate_helpers: true
        echo           clients:
        echo             - graphql_flutter
        echo           naming_convention:
        echo             enum_values: change_case.snake_case
        echo             type_names: change_case.pascal_case
        echo             field_names: change_case.camel_case
        echo           naming_scheme: pathedWithTypes
        echo           null_safe: true
        echo           format_output: true
    ) > build.yaml
    
    REM Clean build cache
    echo   Cleaning build cache...
    if exist ".dart_tool\build" rd /s /q ".dart_tool\build"
    
    REM Run build_runner
    dart run build_runner build --delete-conflicting-outputs
    
    if !errorlevel! equ 0 (
        echo %%m generated successfully
    ) else (
        echo %%m generation failed
        echo.
        echo Debug info:
        echo   Schema: !schema_file!
        echo   Queries: !queries_dir!
        exit /b 1
    )
    
    :continue
)

echo.
echo All modules generated successfully!
echo Generated files location: lib/features/{module}/graphql/graphql_api.graphql.dart
```

---

## 修正後的資料夾結構說明
```
lib/
├── features/
│   ├── notification_page/
│   │   ├── graphql_schema/
│   │   │   └── schema.graphql                      # Backend Schema
│   │   ├── graphql/
│   │   │   ├── queries/
│   │   │   │   └── get_notification_list.graphql  # Your written query
│   │   │   └── graphql_api.graphql.dart            # Auto generated
│   │   ├── notification_page.dart
│   │   ├── notification_state.dart
│   │   └── notification_viewmodel.dart
│   │
│   ├── manage_subscription_page/
│   │   ├── graphql_schema/
│   │   │   └── schema.graphql                      # Backend Schema
│   │   ├── graphql/
│   │   │   ├── queries/
│   │   │   │   └── get_subscription.graphql
│   │   │   └── graphql_api.graphql.dart            # Auto generated
│   │   └── ...
│   │
│   ├── profile_page/
│   │   ├── graphql_schema/
│   │   │   └── schema.graphql
│   │   └── graphql/
│   │       ├── queries/
│   │       │   └── get_profile.graphql
│   │       └── graphql_api.graphql.dart            # Auto generated
│   │
│   ├── settings_page/
│   ├── payment_page/
│   └── analytics_page/