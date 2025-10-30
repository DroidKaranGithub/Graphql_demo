#!/bin/bash

# Define all modules to generate
modules=(
  # "notification_page"
  # "manage_subscription_page"
  # "add_credits"
  # "my_credits"
  # "topics_page"
  # "explore_page"
  # "dashboard"
  # "chat_list_page"
  # "subscribe_chat"
  # "account_edit_page"
  # "chat_experience_page"
  # "favorites_page"
  # "signup"
  # "chat_page"
  # "settings_page"
  # "search_page"
  "creators_dashboard"
  # "account_role_page"
  # "payment_page"
  # "analytics_page"
)

#  "notification_page"
#   "manage_subscription_page"
#   "add_credits"
#   "my_credits"
#   "topics_page"
#   "explore_page"
#   "dashboard"
#   "chat_list_page"
#   "subscribe_chat"
#   "account_edit_page"
#   "settings_page"
#   "payment_page"
#   "analytics_page"
echo "🚀 Starting GraphQL code generation for all modules..."
echo ""

for module in "${modules[@]}"; do
  echo ""
  echo "📦 Generating code for $module..."
  
  # Check if required files exist
  schema_file="lib/features/$module/graphql_schema/schema.graphql"
  queries_dir="lib/features/$module/graphql/queries"
  
  if [ ! -f "$schema_file" ]; then
    echo "  ⚠️  Warning: $schema_file not found, skipping..."
    continue
  fi
  
  if [ ! -d "$queries_dir" ] || [ -z "$(ls -A $queries_dir/*.graphql 2>/dev/null)" ]; then
    echo "  ⚠️  Warning: No .graphql files in $queries_dir, skipping..."
    continue
  fi
  
  # Remove old generated file
  generated_file="lib/features/$module/graphql/graphql_api.graphql.dart"
  if [ -f "$generated_file" ]; then
    rm "$generated_file"
    echo "  🗑️  Removed old generated file"
  fi
  
  # Create build.yaml with correct paths
  cat > build.yaml << 'EOF'
targets:
  $default:
    sources:
      - lib/features/MODULE_NAME/**
      - $package$
    builders:
      graphql_codegen:
        options:
          schema: lib/features/MODULE_NAME/graphql_schema/schema.graphql
          queries_glob: lib/features/MODULE_NAME/graphql/queries/*.graphql
          output: lib/features/MODULE_NAME/graphql/graphql_api.graphql.dart
          add_json_serializable: true
          generate_helpers: true
          clients:
            - graphql_flutter
          naming_convention:
            enum_values: change_case.snake_case
            type_names: change_case.pascal_case
            field_names: change_case.camel_case
          naming_scheme: pathedWithTypes
          null_safe: true
          format_output: true
          type_overrides:
            Upload:
              name: MultipartFile
              import: "package:http/http.dart"
EOF

  # Replace MODULE_NAME with actual module name
  if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/MODULE_NAME/$module/g" build.yaml
  else
    # Linux
    sed -i "s/MODULE_NAME/$module/g" build.yaml
  fi
  
  # Clean build cache
  echo "  🧹 Cleaning build cache..."
  rm -rf .dart_tool/build
  
  # Run build_runner
  dart run build_runner build --delete-conflicting-outputs
  
  if [ $? -eq 0 ]; then
    echo "✅ $module generated successfully"
  else
    echo "❌ $module generation failed"
    echo ""
    echo "🔍 Debug info:"
    echo "   Schema: $schema_file"
    echo "   Queries: $queries_dir"
    echo "   Current build.yaml:"
    cat build.yaml
    exit 1
  fi
done

echo ""
echo "🎉 All modules generated successfully!"
echo "📁 Generated files location: lib/features/{module}/graphql/graphql_api.graphql.dart"