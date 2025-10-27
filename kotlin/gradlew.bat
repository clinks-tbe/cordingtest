
@if EXIST "%~dp0\gradle\wrapper\gradle-wrapper.jar" (
    @echo Off
    setlocal
    set "APP_HOME=%~dp0"
    set "APP_NAME=Gradle"
    set "APP_BASE_NAME=%~n0"
    set "DEFAULT_JVM_OPTS=-Xmx64m" "-Xms64m"

    if "%JAVA_HOME%" == "" (
        set "JAVA_EXE=java.exe"
    ) else (
        set "JAVA_EXE=%JAVA_HOME%\bin\java.exe"
    )

    if not exist "%JAVA_EXE%" (
        echo No Java executable found. Please set the JAVA_HOME variable.
        exit /B 1
    )

    set "CLASSPATH=%APP_HOME%gradle\wrapper\gradle-wrapper.jar"

    set "GRADLE_OPTS=%DEFAULT_JVM_OPTS% %GRADLE_OPTS%"

    "%JAVA_EXE%" %GRADLE_OPTS% -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*

    if ERRORLEVEL 1 (
        exit /B 1
    )
) else (
    echo "gradle-wrapper.jar not found, please run the wrapper task first"
    exit /B 1
)
