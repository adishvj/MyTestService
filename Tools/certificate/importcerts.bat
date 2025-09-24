echo ***************  Starting Import ******************************** >> C:\SSL\Certificates\certimportlog.txt
date/T >> C:\SSL\Certificates\certimportlog.txt

for %%f in (C:\SSL\Certificates\*.cer) do c:\DataService\tools\certificate\certoc -addstore root %%f >> C:\SSL\Certificates\certimportlog.txt
for %%f in (C:\SSL\Certificates\*.cer) do c:\DataService\tools\certificate\certoc -addstore ca %%f >> C:\SSL\Certificates\certimportlog.txt
echo ***************  Import Complete ******************************** >> c:\SSL\Certificates\certimportlog.txt
