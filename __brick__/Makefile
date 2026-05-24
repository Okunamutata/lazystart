ECHO_INFO = @echo "\033[0;34m[RUNNING]\033[0m$(1)"

.PHONY: all clean get runner test format analyze doc rebuild_ios dev prod

all: get runner test analyze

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

format:
	$(call ECHO_INFO, "dart format")
	@dart format . -l 120

analyze:
	$(call ECHO_INFO, "dart analyze")
	@dart analyze

doc:
	$(call ECHO_INFO, "dart doc")
	@dart doc .

run_doc:
	$(call ECHO_INFO, "Hosting docs locally")
	@dart pub global run dhttpd --path doc/api

rebuild_ios:
	$(call ECHO_INFO, "rebuild ios")
	@cd ./ios && rm -rf Pods && pod deintegrate && pod install --repo-update

dev:
	$(call ECHO_INFO, "DEV flavor")
	@flutter run --dart-define-from-file=.env/dev.json

prod:
	$(call ECHO_INFO, "PROD flavor")
	@flutter run --dart-define-from-file=.env/prod.json
