# Overview

CW-Husky is tested in two ways:
1. [Verilog simulation](simulation)
2. [On-target testing](ontarget)

For details on the testbench architecture, look [here](architecture).

## Custom Bitfiles
To use a custom bitfile that you've generated, load it like so:

```Python
scope = cw.scope(bitstream=<path to .bit>)
```

If you've made changes to the FPGA register space in `registers.v`, you'll have
to point to your customized `registers.v`:

```Python
scope = cw.scope(bitstream=<path to your .bit>, registers=<path to your registers.v>)
```

To check which bitfile is currently loaded, use `scope.fpga_buildtime`: this
reports the timestamp that's embedded in the bitfile by Vivado at build time.

