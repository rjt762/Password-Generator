# Specify the path to the wordlist file
$wordlistFilePath = "C:\Setups\word-list-no-swearing-medium.txt"

# Check if the wordlist file exists
if (Test-Path -Path $wordlistFilePath -PathType Leaf) {
    	# Read the wordlist from the file
    	$wordlist = Get-Content -Path $wordlistFilePath
} else {
    	Write-Host "Wordlist file not found at $wordlistFilePath. Downloading from the Internet..."

    	# Define the URL to download the wordlist file from
    	$downloadUrl = "https://github.com/first20hours/google-10000-english/raw/master/google-10000-english-usa-no-swears-medium.txt"

    	# Try to download the file
    	try {
        	Invoke-WebRequest -Uri $downloadUrl -OutFile $wordlistFilePath

        	# Read the downloaded wordlist from the file
        	$wordlist = Get-Content -Path $wordlistFilePath

        	Write-Host "Wordlist downloaded successfully."
    	} catch {
        	Write-Host "Failed to download the wordlist file."
        	exit
    	}
}

# Define the character set as an array
$randomCharacterSet = @('!', '@', '$', '%', '^', '&', '*', '+', '=', '~', '?')

# Loop to generate 10 passwords
for ($i = 1; $i -le 10; $i++) {
    	# Generate a random password
    	$word1 = Get-Random -InputObject $wordlist
    	$word2 = Get-Random -InputObject $wordlist

    	# Capitalize the first letter of word1 and word2
    	$word1 = $word1.Substring(0, 1).ToUpper() + $word1.Substring(1)
    	$word2 = $word2.Substring(0, 1).ToUpper() + $word2.Substring(1)

    	$randomNumbers = -join (1..2 | ForEach-Object {Get-Random -Minimum 0 -Maximum 9})
    	$randomCharacter = $randomCharacterSet | Get-Random -Count 1

    	$password = $word1 + $word2 + $randomNumbers + $randomCharacter

    	# Output the generated password
    	Write-Host "$password"
}
