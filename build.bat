@echo off

set javaPath=%JAVA_HOME%\bin

rmdir /s /q target
mkdir target
dir /b /s | findstr \.java | xargs %javaPath%\javac -sourcepath src\ -d target\
pushd target
%javaPath%\java Build
popd
