# adaseed

An Ada compiler that builds itself from a few bytes, without C.

| Step | Written in | Translates | State |
|---|---|---|---|
| [fortseed](https://github.com/lazy-fortran/fortseed): seed, A1, A2, F0 | bytes, assembly | the Fortran of F0 | runs on three processors |
| Ad1 | Fortran of F0 | the Ada of `ad2.adb` | next |
| Ad2, [ad2.adb](ad2.adb) | Ada, 11,100 tokens | a subset of Ada, itself | runs, translates itself |
| Ad3 … | Ada | more of Ada | open |

The only complete free compiler is GNAT, with 3.2 million tokens in its folder of GCC. It is written in Ada, needs [GNAT 5.4 or newer](https://gcc.gnu.org/install/prerequisites.html) to build, and the back end of GCC, which is C++.
[No complete path from source is known](https://bootstrapping.miraheze.org/wiki/Bootstrapping_Specific_Languages). A compiler of our own that translates GNAT would be the first.

## Ad2

It knows `Integer`, `Character`, `Boolean`, `String` as an argument, arrays, records, procedures and functions, `if`, `case` and loops. Every index, every division and the range of `Integer` are checked, as Ada demands. It has
no access types, packages, generics, exceptions or tasks.

## Run it

```sh
sh bootstrap.sh            # Ad2 for this computer: x86-64, ARM64 (aarch64) or RISC-V (riscv64), into build/x86_64
sh bootstrap.sh riscv64    # for another processor, with qemu-user
fo test                    # tests this processor and all others that qemu-user runs here
```

`bootstrap.sh` downloads [fortseed](https://github.com/lazy-fortran/fortseed) at the commit in `fpm.toml`. GNAT builds Ad2 until Ad1 exists. Ad2 then translates itself and has to write the same bytes. `tests/`
holds programs whose output comes from the usual compiler (`NAME.expected`), and programs that must be rejected or stopped. The tests are written in Fortran and run with [fo](https://github.com/lazy-fortran/fo) or fpm.

## Plan

1. Ad1 in the Fortran of F0, for exactly the Ada of `ad2.adb`.
2. The next files: packages, slices, access types, exceptions, generics.
3. The aim is the Ada in which GNAT is written, so that our compiler translates GNAT. Its back end is the GCC of [cseed](https://github.com/lazy-fortran/cseed). The result is the command `gnat`.
4. A list `steps` for FortOS.

The [plan for all languages](https://github.com/lazy-fortran/fortseed/blob/main/docs/plan.md) puts this after Lua, C and Pascal.

Open: what GNAT needs exactly. Its compiler part has not been measured separately from its library.

Rules that all languages share: [fortseed](https://github.com/lazy-fortran/fortseed#rules-for-all-of-them).

Licensed under [MIT](LICENSE-MIT) or the [GPL](LICENSE-GPL-3) from version 3 on, the licence of GNAT, as you like (`MIT OR GPL-3.0-or-later`). MIT applies unless you choose the other one.

## Origin

Everything here was written for this project, by Christopher Albert with the help of AI programs. No code was copied or translated from another compiler. [Origin, prior art and licences](https://github.com/lazy-fortran/fortseed/blob/main/docs/origin.md) names the projects that built compilers from a few bytes before, above all [stage0](https://github.com/oriansj/stage0-posix), [GNU Mes](https://www.gnu.org/software/mes/) and [live-bootstrap](https://github.com/fosslinux/live-bootstrap), and the ideas that come from them.

## No warranty, no liability

This applies whichever licence you choose, and in addition to its own terms:

- Everything here is provided free of charge and as it is, without warranty of any kind, whether express or implied. That includes fitness for a purpose, freedom from errors, security and the rights of others.
- As far as the law permits, the authors and contributors are not liable for any damage, direct or indirect, that arises from this software, from its use, from programs made with it, or from the fact that it
  cannot be used. That includes lost data, lost profit, interrupted work, damaged devices and gaps in security.
- Nobody is obliged to give support, corrections or updates.
- You use it at your own risk and check yourself whether it suits your purpose. It is not made for uses where an error could endanger people, property or the environment.
