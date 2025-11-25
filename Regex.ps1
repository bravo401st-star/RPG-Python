param([string]$TEXT_FILE_PATH=$null)

function ApplyRegexAndPrintCount {
    # Setup parameters to be used in function.
    param(
        [string]$TEXT,
        [string]$REGEX
    )

    # Guard clause checks to ensure we have something to work with.
    if ($REGEX.Length -le 0) {
        throw "Must Provide REGEX!"
    }
    if ($TEXT.Length -le 0) {
        throw "Must Provide TEXT!"
    }

    # Perform the regex and print results
    Write-Host "`n`nTotal matches for `nREGEX: `"$REGEX`"`n$((Select-String -InputObject $TEXT -Pattern $REGEX -CaseSensitive -AllMatches).Matches.Count)" -ForegroundColor Green
}

# Check for path if none provided then prompt user for a path
if ($TEXT_FILE_PATH.Length -le 0) {
    $TEXT_FILE_PATH = Read-Host "No path provided! Input a path"
}

# Loop to repeat input if input fails.
$flag = $true

# Validate and store content from file
try {
    $content = Get-Content -Path $TEXT_FILE_PATH -ErrorAction Stop
} catch {
    # We caught an error, the file doesn't exist or something of that affect!
    Write-Host "Error opening and parsing file!" -ForegroundColor Red
    $flag = $false
}

while ($flag) {
    # Recieve input from the user.
    $userInput = Read-Host -Prompt "Provide REGEX"
    
    # Try-Catch block to ensure catch and handle errors.
    try {
        # Preform and print regex results
        ApplyRegexAndPrintCount $content $userInput

        # Input was valid and we can flip the flag to exit the loop.
        $flag = $false
    } catch {
        # We caught an error, time to repeat the loop and try user input again.
        Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
}
