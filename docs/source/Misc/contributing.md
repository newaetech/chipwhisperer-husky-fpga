# Contributing

## Branches
- Read all about it [here](../Starting/branches).


## How to Help
- If you're thinking about something that will end up being a big PR, talk
  to us first! Reach out on github, on our
  [forum](https://forum.newae.com/), or on our 
  [discord server](https://discord.gg/chipwhisperer).
- Want to contribute but don't know how? Reach out to us, let us know your
  capabilities and interests, and we'll see if there's anything that lines
  up with that.


## Basic Things
- Dependence on non-free commercial tools should be avoided.
- Verilog is prefered unless there's a good reason for it.
- Wrap modules with `` `default_nettype`` to avoid unintended wires.
- Use the standard `` `timescale``.
- Use a single Verilog module per file.
- Try to follow our basic coding style.


## Testing
- Any new functionality must have a test plan.
- Simulation is always prefered, but sometimes on-target testing is
  necessary.
- `cocotb` testbenches are prefered.
- **Don't underestimate testing!** Husky has gotten complex enough that
  the "design" portion of adding a new feature can pale in comparison to the
  "testing" portion of making sure the new feature works as intended in all
  the ways that a new feature can interact with the rest of Husky.


## Clocks
- Husky has a **lot** of clock domains. Adding more should be *very carefully*
  considered.

