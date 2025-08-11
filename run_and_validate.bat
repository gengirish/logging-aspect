@echo off
REM Shell script to run and validate the Maven project and its test cases
REM Project: logging-aspect (Spring AOP Logging Aspect)

setlocal enabledelayedexpansion

REM Color codes for output formatting (Windows)
set "RED=[91m"
set "GREEN=[92m"
set "YELLOW=[93m"
set "BLUE=[94m"
set "NC=[0m"

REM Function to print colored output
:print_status
echo %BLUE%[INFO]%NC% %~1
goto :eof

:print_success
echo %GREEN%[SUCCESS]%NC% %~1
goto :eof

:print_warning
echo %YELLOW%[WARNING]%NC% %~1
goto :eof

:print_error
echo %RED%[ERROR]%NC% %~1
goto :eof

:print_header
echo.
echo %BLUE%================================%NC%
echo %BLUE% %~1%NC%
echo %BLUE%================================%NC%
echo.
goto :eof

REM Function to check if Maven is installed
:check_maven
call :print_status "Checking Maven installation..."
where mvn >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Maven is not installed or not in PATH"
    call :print_error "Please install Maven and ensure it's in your PATH"
    exit /b 1
)

for /f "tokens=*" %%i in ('mvn -version 2^>nul ^| findstr /r "Apache Maven"') do set mvn_version=%%i
call :print_success "Maven found: !mvn_version!"
goto :eof

REM Function to check Java version
:check_java
call :print_status "Checking Java installation..."
where java >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Java is not installed or not in PATH"
    exit /b 1
)

for /f "tokens=*" %%i in ('java -version 2^>^&1 ^| findstr /r "version"') do set java_version=%%i
call :print_success "Java found: !java_version!"
goto :eof

REM Function to validate project structure
:validate_project_structure
call :print_status "Validating project structure..."

set required_files=pom.xml "src\main\java\com\example\config\LoggingAspect.java" "src\test\java\com\example\aspect\LoggingAspectTest.java"

for %%f in (%required_files%) do (
    if not exist %%f (
        call :print_error "Required file missing: %%f"
        exit /b 1
    )
)

call :print_success "Project structure validation passed"
goto :eof

REM Function to clean the project
:clean_project
call :print_status "Cleaning project..."
mvn clean >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Failed to clean project"
    exit /b 1
)
call :print_success "Project cleaned successfully"
goto :eof

REM Function to compile the project
:compile_project
call :print_status "Compiling project..."
mvn compile -q >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Compilation failed"
    exit /b 1
)
call :print_success "Project compiled successfully"
goto :eof

REM Function to compile test sources
:compile_tests
call :print_status "Compiling test sources..."
mvn test-compile -q >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Test compilation failed"
    exit /b 1
)
call :print_success "Test sources compiled successfully"
goto :eof

REM Function to run tests
:run_tests
call :print_status "Running tests..."

mvn test -q > test_output.log 2>&1
if %errorlevel% neq 0 (
    call :print_error "Tests failed"
    echo Test output:
    type test_output.log
    exit /b 1
)

call :print_success "All tests passed"

REM Extract test results
if exist "target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml" (
    for /f "tokens=2 delims==" %%a in ('findstr "tests=" target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml') do (
        for /f "tokens=1 delims=^"" %%b in ("%%a") do set test_count=%%b
    )
    for /f "tokens=2 delims==" %%a in ('findstr "failures=" target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml') do (
        for /f "tokens=1 delims=^"" %%b in ("%%a") do set failures=%%b
    )
    for /f "tokens=2 delims==" %%a in ('findstr "errors=" target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml') do (
        for /f "tokens=1 delims=^"" %%b in ("%%a") do set errors=%%b
    )
    call :print_success "Test Results: !test_count! tests run, !failures! failures, !errors! errors"
)
goto :eof

REM Function to validate test coverage
:validate_test_coverage
call :print_status "Validating test coverage..."

if exist "target\test-classes\com\example\config\LoggingAspectTest.class" (
    call :print_success "Test classes found and compiled"
) else (
    call :print_warning "Test classes not found in expected location"
)

if exist "target\classes\com\example\config\LoggingAspect.class" (
    call :print_success "Main classes found and compiled"
) else (
    call :print_error "Main classes not found"
    exit /b 1
)
goto :eof

REM Function to run dependency check
:check_dependencies
call :print_status "Checking project dependencies..."

mvn dependency:resolve -q >nul 2>&1
if %errorlevel% neq 0 (
    call :print_error "Failed to resolve dependencies"
    exit /b 1
)
call :print_success "All dependencies resolved successfully"
goto :eof

REM Function to validate specific test methods
:validate_test_methods
call :print_status "Validating individual test methods..."

set test_methods=testLogExecutionTime testLogExecutionTimeWithException testLogExecutionTimeMultipleCalls

for %%m in (%test_methods%) do (
    mvn test -Dtest="LoggingAspectTest#%%m" -q >nul 2>&1
    if !errorlevel! neq 0 (
        call :print_error "Test method '%%m' failed"
        exit /b 1
    )
    call :print_success "Test method '%%m' passed"
)
goto :eof

REM Function to generate project report
:generate_report
call :print_status "Generating project report..."

echo Project Validation Report > validation_report.txt
echo ========================= >> validation_report.txt
echo Date: %date% %time% >> validation_report.txt
echo Project: logging-aspect >> validation_report.txt
echo. >> validation_report.txt

echo Maven Version: >> validation_report.txt
mvn -version >> validation_report.txt 2>&1
echo. >> validation_report.txt

echo Java Version: >> validation_report.txt
java -version >> validation_report.txt 2>&1
echo. >> validation_report.txt

echo Dependencies: >> validation_report.txt
mvn dependency:list -q >> validation_report.txt 2>&1
echo. >> validation_report.txt

if exist "target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml" (
    echo Test Results Summary: >> validation_report.txt
    findstr /r "tests= failures= errors= time=" target\surefire-reports\TEST-com.example.aspect.LoggingAspectTest.xml >> validation_report.txt
)

call :print_success "Report generated: validation_report.txt"
goto :eof

REM Function to cleanup temporary files
:cleanup
call :print_status "Cleaning up temporary files..."
if exist test_output.log del test_output.log
call :print_success "Cleanup completed"
goto :eof

REM Main execution
:main
call :print_header "Maven Project Validation Script"
call :print_status "Starting validation for logging-aspect project..."

REM Pre-flight checks
call :check_java
if %errorlevel% neq 0 exit /b 1

call :check_maven
if %errorlevel% neq 0 exit /b 1

call :validate_project_structure
if %errorlevel% neq 0 exit /b 1

call :print_header "Building and Testing Project"

REM Build and test
call :clean_project
if %errorlevel% neq 0 exit /b 1

call :check_dependencies
if %errorlevel% neq 0 exit /b 1

call :compile_project
if %errorlevel% neq 0 exit /b 1

call :compile_tests
if %errorlevel% neq 0 exit /b 1

call :validate_test_coverage
if %errorlevel% neq 0 exit /b 1

call :run_tests
if %errorlevel% neq 0 exit /b 1

call :validate_test_methods
if %errorlevel% neq 0 exit /b 1

call :print_header "Generating Report"
call :generate_report

call :print_header "Validation Complete"
call :print_success "All validations passed successfully!"
call :print_success "The logging-aspect project is working correctly."

call :cleanup
goto :eof

REM Run main function
call :main
