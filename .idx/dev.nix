{ pkgs, ... }: {
  # 1. Add packages for all languages
  packages = [
    # Ruby and Ruby on Rails
    pkgs.ruby
    pkgs.bundler
    pkgs.sqlite
    # JavaScript/TypeScript
    pkgs.nodejs_20
    # PHP
    pkgs.php82
    pkgs.php82Packages.composer
    # Java
    pkgs.jdk17
    pkgs.maven
    # Python
    pkgs.python3
    pkgs.python3Packages.pip
    # Go
    pkgs.go
    # Swift
    pkgs.swift
    # Kotlin
    pkgs.kotlin
    pkgs.gradle
  ];

  # Set JAVA_HOME to ensure Kotlin can find a valid Java executable
  env = {
    JAVA_HOME = "${pkgs.jdk17}";
  };

  idx = {
    # 2. Add VS Code extensions for all languages
    extensions = [
      # Ruby
      "rebornix.ruby"
      # JavaScript/TypeScript
      "dbaeumer.vscode-eslint"
      # PHP
      "bmewburn.vscode-intelephense-client"
      # Java
      "vscjava.vscode-java-pack"
      # Python
      "ms-python.python"
      # Go
      "golang.go"
      # Kotlin
      "fwcd.kotlin"
      # Swift
      "sswg.swift-lang"
    ];

    # 3. Add installation commands for each language
    workspace = {
      onCreate = {
        # Ruby on Rails (existing)
        rails-bundle-install = "cd ruby-on-rails && bundle install";
        rails-db-setup = "cd ruby-on-rails && bundle exec rails db:setup";
        # Ruby
        ruby-bundle-install = "cd ruby && bundle install";
        # JavaScript
        js-npm-install = "cd javascript && npm install";
        # TypeScript
        ts-npm-install = "cd typescript && npm install";
        # PHP
        php-composer-install = "cd php && composer install";
        # Java (using Maven as pom.xml exists)
        java-maven-install = "cd java && mvn install";
        # Python
        python-pip-install = "pip install -r python/requirements.txt";
        # Kotlin (using Gradle)
        kotlin-gradle-test = "cd kotlin && ./gradlew test";
        # Go (assuming go.mod exists or will be created)
        go-mod-tidy = "mkdir -p go && cd go && go mod init example.com/m || go mod tidy";
        # Swift
        # swift-build = "cd swift && swift build";
      };

      # Keep the existing onStart for Ruby on Rails
      onStart = {
        run-tests = "cd ruby-on-rails && bundle exec rspec spec/models/order_spec.rb";
        run-php-tests = "cd php && composer test";
      };
    };

    # Keep the existing previews for Ruby on Rails
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["rails" "server" "-p" "$PORT" "-b" "0.0.0.0"];
          manager = "web";
        };
      };
    };
  };
}
