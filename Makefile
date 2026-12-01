PROJECT = StreamBox.xcodeproj
SCHEME = StreamBox
DESTINATION = platform=iOS Simulator,name=iPhone 16 Pro,OS=18.6

build:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -sdk iphonesimulator -destination '$(DESTINATION)' build CODE_SIGNING_ALLOWED=NO

demo: build

media:
	./scripts/transcode-video.sh

test:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -sdk iphonesimulator -destination '$(DESTINATION)' test CODE_SIGNING_ALLOWED=NO
