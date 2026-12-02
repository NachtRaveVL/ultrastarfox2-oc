set path=%path%;c:\bin
cd sf2
if exist sf.rom del sf.rom
make sf.rom
if errorlevel 1 goto build_failed
if not exist sf.rom goto build_failed
cd ..
copy sf2\sf.rom sf2.sfc
copy sf2\symbols.txt symbols.txt
del sf2\*.rom
del sf2\*.sob
del sf2\symbols.txt
exit

:build_failed
if exist sf.rom del sf.rom
echo Build failed. SF2.SFC was not updated.
exit
