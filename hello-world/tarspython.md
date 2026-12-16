# Python Hello with tarsc (preview)

For generation alone, run `"$TARSC_EXECUTABLE" --python_out=. Hello.tars` in HelloServer without a Go or C++ toolchain. Native mode creates `Test/Hello.py` from the module name. Both `tars2py` and `tars2python` write directly to the requested directory, so pass `--dir=Test`. Use `from Test.Hello import HelloProxy`. Sibling imports are relative and existing `__init__.py` files are preserved.

Install the updated TarsPython wheel containing `tars.kernel` for your interpreter in a virtual environment. Start at the workspace root containing the python checkout and substitute the verified compiler path. The temporary example listens on loopback only.

```sh
export TARSC_EXECUTABLE=/absolute/path/to/tarsc
work=$(mktemp -d)
cp -R python/example/HelloServer "$work/"
cd "$work/HelloServer"
tars2py --dir=Test Hello.tars
sed -e '/^[[:space:]]*node=/d' -e '/^[[:space:]]*locator=/d' \
    -e '/^[[:space:]]*stat=/d' -e '/^[[:space:]]*property=/d' \
    -e 's/0\.0\.0\.0/127.0.0.1/g' Test.HelloServer.config.conf >local.conf
pwd
python HelloServer.py --config=local.conf
```

In another terminal activate the same environment, switch to the directory printed by pwd and run `python HelloClient.py`. Expect 7 synchronously and 300 in the callback. Stop the server with Ctrl+C.

`TARSC_BIN` also accepts an absolute host executable path. Unset both variables to use the wheel's bundled generator. If the wheel embeds tarsc, reinstall the legacy wheel to restore the original generator.
