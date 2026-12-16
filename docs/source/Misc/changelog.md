# Changelog

## Towards next release (currently on the develop branch):
- add an example custom register block to help guide user customizations
- consolidate register address space and set aside a block of addresses for
  user customizations
- put `clk_usb` explicitely on global buffer to help building with newer Vivado
  versions (done by [@MagicalTux](https://github.com/MagicalTux))
- add target clock dropped detect logic, to help resolve 
  [chipwhisperer issue 592](https://github.com/newaetech/chipwhisperer/issues/592)

## 7.0.0
- `userio.v` refactored, minor improvements
- add `hw_bb_trig.v` module
- fix soft power-on logic
- reset improvements to fix [issue 23](https://github.com/newaetech/chipwhisperer-husky-fpga/issues/23)
  (reset fail when ADC clock frequency is high)
- support iverilog 12.0
- support cocotb 1.9.2
- fix [issue 24](https://github.com/newaetech/chipwhisperer-husky-fpga/issues/24)
  (possible missing glitches)
- fully re-architect ADC sample storage to increase storage and ease timing
- make SAM3U register R/W interface more reliable and add mechanisms to
  validate it
- miscellaneous testbench fixes
- fix [issue 28](https://github.com/newaetech/chipwhisperer-husky-fpga/issues/28)
  (async basic trigger can fail)
- new readthedocs site
- add warnings to `fpga-common` modules to catch CDC issues in simulation


