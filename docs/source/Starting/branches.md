# Branches, Bitfiles, and Releases

While the Husky FPGA code lives in its 
[own repository](https://github.com/newaetech/chipwhisperer-husky-fpga), 
it is closely tied to the 
[main ChipWhisperer repository](https://github.com/newaetech/chipwhisperer).

- The two repositories are tied by necessity: in general, the
  `chipwhisperer` API will require a particular FPGA bitfile. This is
  managed by placing the FPGA bitfile in the `chipwhisperer` repository. So,
  the `chipwhisperer-husky-fpga` repository contains all of the FPGA
  development source files and the resulting bitfile, while the
  `chipwhisperer` repository contains only the bitfile.

- The two repositories are kept separate for a single practical reason: most
  ChipWhisperer users will never look at the FPGA source code, and we want
  to keep the size of the main ChipWhisperer repository as small as
  possible.

FPGA development is done on feature branches. To prevent the size of the
repository from getting out of hand, no bitfiles are committed on the
feature branch. 

When work on a new feature or fix is complete, the feature branch is merged
into the `develop` branch; this is when a new bitfile would be committed to
the repository. The develop branch of the `chipwhisperer` repo would also be
updated at this time with the new bitfile and any related Python API updates
that are required.

While the develop branch should be considered "bleeding-edge", we like to
perform full [test](../Testing/testing) of any new bitfiles on the
`develop` branch. Since FPGA bugs tend to be fairly time-consuming to
investigate and fix, we try to "get it right" the first time.


## Releases
When a [ChipWhisperer
release](https://github.com/newaetech/chipwhisperer/releases) is made, both the
`chipwhisperer` and `chipwhisperer-husky-fpga` repositories are tagged
accordingly. On the FPGA side, the `develop` branch is merged into the
`main` branch.


## Which Branch Should You Use?
If you are looking to contribute to Husky development, you must use the
`develop` branch. This will make it much easier to merge your contributions.

If however you are doing some customizations that you don't intend to bring
back to us, use whatever makes sense for you, keeping in mind that while the
master branch may have been better tested, it won't have any recent
improvements that have not been released yet.

