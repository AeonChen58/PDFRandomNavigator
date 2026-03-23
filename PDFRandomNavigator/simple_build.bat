@echo off
echo ========================================
echo SIMPLE APK Builder - No Gradle Wrapper
echo ========================================
echo.

echo Step 1: Downloading Gradle and Java...
echo This will take a few minutes...

powershell -Command "& {$ProgressPreference='SilentlyContinue'; try { 
    Write-Host 'Downloading Java JDK...';
    Invoke-WebRequest -Uri 'https://download.java.net/java/GA/jdk17.0.2/dfd4a8d0985749f896bed50d7138ee7f/8/GPL/openjdk-17.0.2_windows-x64_bin.zip' -OutFile 'jdk17.zip' -UseBasicParsing;
    
    Write-Host 'Downloading Gradle...';
    Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.2-bin.zip' -OutFile 'gradle.zip' -UseBasicParsing;
    
    Write-Host 'Extracting Java...';
    Expand-Archive -Path 'jdk17.zip' -DestinationPath '.' -Force;
    
    Write-Host 'Extracting Gradle...';
    Expand-Archive -Path 'gradle.zip' -DestinationPath '.' -Force;
    
    Write-Host 'Setting up environment...';
    for /f 'tokens=*' %%i in ('dir /b /ad jdk* 2^>nul') do set JAVA_HOME=%cd%\%%i;
    for /f 'tokens=*' %%i in ('dir /b /ad gradle* 2^>nul') do set GRADLE_HOME=%cd%\%%i;
    set PATH=%JAVA_HOME%\bin;%GRADLE_HOME%\bin;%PATH%;
    
    Write-Host 'Building APK...';
    call '%GRADLE_HOME%\bin\gradle.bat' assembleDebug;
    
    if %errorlevel% equ 0 (
        Write-Host 'BUILD SUCCESSFUL!';
        Write-Host 'APK Location: app\build\outputs\apk\debug\app-debug.apk';
    ) else {
        Write-Host 'BUILD FAILED - Use GitHub method instead';
    }
    
    Write-Host 'Cleaning up...';
    del jdk17.zip gradle.zip;
    
} catch { Write-Host 'Download failed: ' + $_.Exception.Message }}"
