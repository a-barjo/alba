function Get-Greeting {
   [CmdletBinding()]
   param(
      [Parameter(Mandatory, ValueFromPipeline)]
      [string]$Name
   )
   process {
      [PSCustomObject]@{
         Name = $Name
         Greeting = "Hello, $Name!"
      }
   }
}

"Alice", "Bob" | Get-Greeting | Format-Table
