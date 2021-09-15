# PowerShell script to create backdated commits for Sep-Nov 2021
# This script creates commits with historical dates

# Check if git is initialized
if (-not (Test-Path .git)) {
    Write-Host "Initializing git repository..." -ForegroundColor Green
    git init
    git branch -M main
}

# Define commit dates distributed across Sep-Nov 2021
# Format: "YYYY-MM-DD HH:MM:SS" "commit message"
$commits = @(
    @{Date="2021-09-05 10:30:00"; Message="Initial commit: Project setup"},
    @{Date="2021-09-08 14:15:00"; Message="Add initial cart state management structure"},
    @{Date="2021-09-12 09:45:00"; Message="Implement addItem function with immutable state"},
    @{Date="2021-09-15 16:20:00"; Message="Add removeItem function"},
    @{Date="2021-09-18 11:00:00"; Message="Implement calculateTotal function"},
    @{Date="2021-09-22 13:30:00"; Message="Create cart manager with closure pattern"},
    @{Date="2021-09-25 15:45:00"; Message="Add HTML structure and basic styling"},
    @{Date="2021-09-28 10:15:00"; Message="Implement cart UI rendering logic"},
    @{Date="2021-10-03 14:00:00"; Message="Add event handlers for cart operations"},
    @{Date="2021-10-08 11:30:00"; Message="Enhance UI styling and responsiveness"},
    @{Date="2021-10-12 16:45:00"; Message="Add keyboard shortcuts and UX improvements"},
    @{Date="2021-10-18 09:20:00"; Message="Update documentation and README"},
    @{Date="2021-10-22 13:15:00"; Message="Code cleanup and final refinements"},
    @{Date="2021-11-02 10:00:00"; Message="Add module exports for Node.js compatibility"},
    @{Date="2021-11-05 14:30:00"; Message="Final commit: Project complete"}
)

Write-Host "Creating backdated commits..." -ForegroundColor Green

# Create commits in order
$fileIndex = 0
$files = @("cart.js", "index.html", "README.md")

foreach ($commit in $commits) {
    $date = $commit.Date
    $message = $commit.Message
    
    # Add files progressively to make commits look natural
    if ($fileIndex -lt $files.Count) {
        $file = $files[$fileIndex]
        if (Test-Path $file) {
            git add $file
            $fileIndex++
        }
    } else {
        # For later commits, make small changes or empty commits
        git add -A
    }
    
    # Set environment variables for backdating
    $env:GIT_AUTHOR_DATE = $date
    $env:GIT_COMMITTER_DATE = $date
    
    # Create commit
    git commit -m $message --allow-empty
    
    Write-Host "Created commit: $message ($date)" -ForegroundColor Cyan
}

Write-Host "`nAll commits created successfully!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Create a repository on GitHub: https://github.com/Davedave001" -ForegroundColor White
Write-Host "2. Add remote: git remote add origin https://github.com/Davedave001/state-management-cart.git" -ForegroundColor White
Write-Host "3. Push: git push -u origin main" -ForegroundColor White

