# Rebuilds RadbroPet.exe using the C# compiler that ships with Windows.
$here = $PSScriptRoot
$fw = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319"
$res = Get-ChildItem "$here\sprites\*.png" | ForEach-Object { "/resource:$($_.FullName),$($_.Name)" }
$res += "/resource:$here\quotes.txt,quotes.txt"
$res += "/resource:$here\sprites\LICENSE,sprites.LICENSE"
& "$fw\csc.exe" /nologo /target:winexe /optimize+ "/out:$here\RadbroPet.exe" "/lib:$fw\WPF" /r:PresentationCore.dll /r:PresentationFramework.dll /r:WindowsBase.dll /r:System.Xaml.dll $res "$here\RadbroPet.cs"
exit $LASTEXITCODE
