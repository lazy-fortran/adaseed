# adaseed

An Ada compiler that builds itself from a few bytes, without C.

| Step | Written in | Translates | State |
|---|---|---|---|
| [fortseed](https://github.com/lazy-fortran/fortseed): seed, A1, A2, F0 | bytes, assembly | the Fortran of F0 | runs on three processors |
| Ad1 | Fortran of F0 | the Ada of `ad2.adb` | after C1 and G1 |
| Ad2, [ad2.adb](ad2.adb) | Ada, 11,100 tokens | a subset of Ada, itself | runs, translates itself |
| Ad3 … | Ada | more of Ada | open |

The only complete free compiler is GNAT, with 3.2 million tokens in its folder of GCC. It is written in Ada, needs [GNAT 5.4 or newer](https://gcc.gnu.org/install/prerequisites.html) to build, and the back end of GCC, which is C++.
[No complete path from source is known](https://bootstrapping.miraheze.org/wiki/Bootstrapping_Specific_Languages). A compiler of our own that translates GNAT would be the first.

## Ad2

It knows `Integer`, `Character`, `Boolean`, `String` as an argument, arrays, records, procedures and functions, `if`, `case` and loops. Every index, every division and the range of `Integer` are checked, as Ada demands. It has
no access types, packages, generics, exceptions or tasks.

## Run it

```sh
make -j4 test                 # for this computer: x86-64, ARM64 (aarch64) or RISC-V (riscv64)
make -j4 test ARCH=riscv64    # for another processor, with qemu-user
```

The Makefile downloads [fortseed](https://github.com/lazy-fortran/fortseed) at a fixed commit. GNAT builds Ad2 until Ad1 exists. Ad2 then translates itself and has to write the same bytes. `tests/`
holds programs whose output comes from the usual compiler (`NAME.expected`), and programs that must be rejected or stopped.

## Plan

1. Ad1 in the Fortran of F0, for exactly the Ada of `ad2.adb`.
2. The next files: packages, slices, access types, exceptions, generics.
3. Decide which Ada is the aim: the part that GNAT itself is written in, which would open the path to GNAT, or SPARK for small proved programs.

Open: what GNAT needs exactly. Its compiler part has not been measured separately from its library.

Rules that all languages share: [fortseed](https://github.com/lazy-fortran/fortseed#rules-for-all-of-them). MIT licence.
