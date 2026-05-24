# Define echo macro
ECHO_INFO = @echo "\033[0;34m[RUNNING]\033[0m$(1)"

.PHONY: all clean get runner test format analyze tidy_assets rebuild_ios dev prod unused_files unused_funcs generate_route_graph  doc

all: get runner test analyze
go: all clean get runner test format analyze tidy_assets unused_files unused_funcs generate_route_graph  doc
clean:
	$(call ECHO_INFO, "flutter clean")
	@flutter clean
	@$(MAKE) get

get:
	$(call ECHO_INFO, "flutter pub get")
	@flutter pub get

runner:
	$(call ECHO_INFO, "dart build_runner")
	@dart run build_runner build --delete-conflicting-outputs
	@$(MAKE) format

test:
	$(call ECHO_INFO, "flutter test")
	@flutter test --no-pub


generate_route_graph:
	$(call ECHO_INFO, "Generating Route Graph")
	@dart run tool/generate_route_graph.dart -i lib/packages/go_router/config/router_config.dart


format:
	$(call ECHO_INFO, "dart format")
	@dart format . -l 120

doc:
	$(call ECHO_INFO, "dart doc")
	@dart doc .

run_doc:
	$(call ECHO_INFO, "Hosting docs locally")
	@dart pub global run dhttpd --path doc/api

# Run this to host the docs locally @ port 8080
# Note: You need to have dhttpd installed globally to run this command
# You can install it using the following command: dart pub global activate dhttpd
# dart pub global run dhttpd --path doc/api

analyze:
	$(call ECHO_INFO, "dart analyze")
	@dart analyze

tidy_assets:
	$(call ECHO_INFO, "tidy assets")
	@find assets/ -type f -exec basename {} \; | while read filename; do \
		if ! grep -rq $$filename lib/; then echo "Orphaned: $$filename"; fi; \
	done

rebuild_ios:
	$(call ECHO_INFO, "rebuild ios")
	@cd ./ios && rm -rf Pods && pod deintegrate && pod install --repo-update

dev:
	$(call ECHO_INFO, "DEV flavor")
	@flutter run --flavor=dev --dart-define-from-file=.env/dev.json

prod:
	$(call ECHO_INFO, "PROD flavor")
	@flutter run --flavor=prod --dart-define-from-file=.env/prod.json

unused_files:
	$(call ECHO_INFO, "checking unused files")
	@find ./lib -type f | while read file; do \
		if ! grep -rl "$$(basename "$$file")" ./lib | grep -q -v "$$file"; then \
			echo "$$file is unused"; \
		fi; \
	done

unused_funcs:
	$(call ECHO_INFO, "checking unused functions")
	@dart run scripts/unused.dart


build_ios:
	flutter build ios --debug --flavor dev --simulator --dart-define-from-file=.env/dev.json

build_android:
	flutter build apk --debug --flavor dev --dart-define-from-file=.env/dev.json

#For the upload to work you mus build using build_ios
maestro_upload_ios:
	@test -n "$(MAESTRO_API_KEY)" || (echo "Set MAESTRO_API_KEY before uploading to Maestro"; exit 1)
	@maestro cloud \
			--app-file build/ios/iphonesimulator/Runner.app \
			--apiKey "$(MAESTRO_API_KEY)" \
			--device-model iphone-15 \
			--device-os iOS-17-5 \
			--env APP_ID=com.FloatMe.FloatMe-iOS-V1.dev \
			--include-tags tier1 \
			--exclude-tags broken \
			--name "Tier 1" \
			--test-suite-name "Tier 1" \
			--async \
			.maestro/

#For the upload to work you mus build using build_android
maestro_upload_android:
	@test -n "$(MAESTRO_API_KEY)" || (echo "Set MAESTRO_API_KEY before uploading to Maestro"; exit 1)
	@maestro cloud \
			--app-file build/app/outputs/flutter-apk/app-dev-debug.apk \
			--apiKey "$(MAESTRO_API_KEY)" \
			--device-model pixel_6 \
			--env APP_ID=io.floatme.floatmeapp.dev \
			--include-tags tier1 \
			--exclude-tags broken \
			--name "Tier 1" \
			--test-suite-name "Tier 1" \
			--async \
			.maestro/

maestro_build_upload:
	@$(MAKE) build_android
	@$(MAKE) build_ios
	@$(MAKE) maestro_upload_android
	@$(MAKE) maestro_upload_ios