# Project Validation Scripts

This repository contains shell scripts to run and validate the Maven-based logging-aspect project and its test cases.

## Project Overview

The **logging-aspect** project is a Spring AOP (Aspect-Oriented Programming) application that provides logging functionality using AspectJ. It includes:

- **Main Class**: `LoggingAspect.java` - A Spring AOP aspect that logs method execution times
- **Test Class**: `LoggingAspectTest.java` - JUnit tests for the logging aspect
- **Dependencies**: Spring AOP, AspectJ, JUnit, Mockito, SLF4J

## Available Scripts

### 1. run_and_validate.sh (Linux/macOS/Git Bash)

A comprehensive bash script for Unix-like systems.

### 2. run_and_validate.bat (Windows)

A Windows batch file equivalent with the same functionality.

## Prerequisites

Before running the validation scripts, ensure you have:

1. **Java Development Kit (JDK)** - Version 8 or higher
2. **Apache Maven** - Version 3.6 or higher
3. **Internet connection** - For downloading dependencies

### Checking Prerequisites

```bash
# Check Java installation
java -version

# Check Maven installation
mvn -version
```

## Usage

### On Windows:

```cmd
run_and_validate.bat
```

### On Linux/macOS/Git Bash:

```bash
./run_and_validate.sh
```

## What the Scripts Do

The validation scripts perform the following operations in sequence:

### 1. Pre-flight Checks

- ✅ Verify Java installation and version
- ✅ Verify Maven installation and version
- ✅ Validate project structure and required files

### 2. Project Build and Validation

- 🧹 Clean the project (`mvn clean`)
- 📦 Resolve and validate dependencies (`mvn dependency:resolve`)
- 🔨 Compile main source code (`mvn compile`)
- 🔨 Compile test source code (`mvn test-compile`)
- ✅ Validate compiled classes exist

### 3. Test Execution and Validation

- 🧪 Run all tests (`mvn test`)
- 📊 Extract and display test results
- 🎯 Run individual test methods:
  - `testLogExecutionTime`
  - `testLogExecutionTimeWithException`
  - `testLogExecutionTimeMultipleCalls`

### 4. Reporting

- 📄 Generate comprehensive validation report (`validation_report.txt`)
- 🧹 Clean up temporary files

## Output

The scripts provide colored, structured output showing:

- **[INFO]** - General information messages
- **[SUCCESS]** - Successful operations
- **[WARNING]** - Non-critical issues
- **[ERROR]** - Critical failures that stop execution

### Sample Output

```
================================
 Maven Project Validation Script
================================

[INFO] Starting validation for logging-aspect project...
[INFO] Checking Java installation...
[SUCCESS] Java found: openjdk version "11.0.2" 2019-01-15
[INFO] Checking Maven installation...
[SUCCESS] Maven found: Apache Maven 3.8.1
[INFO] Validating project structure...
[SUCCESS] Project structure validation passed

================================
 Building and Testing Project
================================

[INFO] Cleaning project...
[SUCCESS] Project cleaned successfully
[INFO] Checking project dependencies...
[SUCCESS] All dependencies resolved successfully
[INFO] Compiling project...
[SUCCESS] Project compiled successfully
[INFO] Compiling test sources...
[SUCCESS] Test sources compiled successfully
[INFO] Validating test coverage...
[SUCCESS] Test classes found and compiled
[SUCCESS] Main classes found and compiled
[INFO] Running tests...
[SUCCESS] All tests passed
[SUCCESS] Test Results: 3 tests run, 0 failures, 0 errors
[INFO] Validating individual test methods...
[SUCCESS] Test method 'testLogExecutionTime' passed
[SUCCESS] Test method 'testLogExecutionTimeWithException' passed
[SUCCESS] Test method 'testLogExecutionTimeMultipleCalls' passed

================================
 Generating Report
================================

[INFO] Generating project report...
[SUCCESS] Report generated: validation_report.txt

================================
 Validation Complete
================================

[SUCCESS] All validations passed successfully!
[SUCCESS] The logging-aspect project is working correctly.
```

## Generated Files

After running the script, you'll find:

- **`validation_report.txt`** - Detailed project validation report containing:
  - Date and time of validation
  - Maven and Java version information
  - Project dependencies list
  - Test execution summary

## Troubleshooting

### Common Issues

1. **Maven not found**

   - Install Maven from https://maven.apache.org/
   - Add Maven to your system PATH

2. **Java not found**

   - Install JDK 8 or higher
   - Set JAVA_HOME environment variable

3. **Compilation failures**

   - Check internet connection for dependency downloads
   - Verify project structure is intact

4. **Test failures**
   - Review test output in the console
   - Check `target/surefire-reports/` for detailed test reports

### Manual Commands

If you prefer to run Maven commands manually:

```bash
# Clean and compile
mvn clean compile

# Run tests
mvn test

# Generate dependency list
mvn dependency:list

# Run specific test
mvn test -Dtest="LoggingAspectTest#testLogExecutionTime"
```

## Project Structure

```
logging-aspect/
├── pom.xml
├── src/
│   ├── main/
│   │   └── java/
│   │       └── com/
│   │           └── example/
│   │               └── config/
│   │                   └── LoggingAspect.java
│   └── test/
│       └── java/
│           └── com/
│               └── example/
│                   └── aspect/
│                       └── LoggingAspectTest.java
├── run_and_validate.sh
├── run_and_validate.bat
└── README.md
```

## Exit Codes

- **0** - All validations passed successfully
- **1** - Validation failed (check error messages for details)

## Support

If you encounter issues:

1. Check the generated `validation_report.txt` for detailed information
2. Review the console output for specific error messages
3. Ensure all prerequisites are properly installed
4. Verify internet connectivity for dependency downloads
