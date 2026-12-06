source "https://rubygems.org"

gem "fastlane"
gem "cocoapods"
gem "json", ">= 2.21.2"
gem "multi_json"

plugins_path = File.join(File.dirname(__FILE__), "fastlane", "Pluginfile")
eval_gemfile(plugins_path) if File.exist?(plugins_path)

gem "xcodeproj", "~> 1.28"
