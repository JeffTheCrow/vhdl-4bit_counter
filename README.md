##### Overview



**This project implements a basic 4-bit counter realized using JK flip-flops in VHDL with asynchronous reset.**



##### Features



* RTL implementation in VHDL
* Asynchronous active-high reset
* Clocked JK flip-flop behaviour
* Simulation verified in ModelSim



##### Project Structure



rtl/jkff.vhd -- RTL design of a JK flip-flop with asynchronous reset

rtl/four\_bit\_counter.vhd -- RTL design of a 4-bit counter with asynchronous reset

tb/four\_bit\_counter\_tb.vhd -- Self-checking testbench

.gitignore -- Excludes simulation artifacts

README.md -- Project documentation



##### Simulation



In order to compile and run the simulation paste the following commands into your terminal:



vlib work

vmap work work

vcom rtl/jkff.vhd

vcom rtl/four\_bit\_counter.vhd

vcom tb/four\_bit\_counter\_tb.vhd

vsim work.four\_bit\_counter\_tb.vhd



Your ModelSim should open now, in the Transcript window in ModelSim run



run -all



##### Testbench Strategy



This project has a self-checking, direct-test testbench. It performs:

- Reset Check
- Full-Cycle Count Check
- Mid-Count Reset Check
- Resume-After-Reset Check.

Status of the checks (Pass or Fail) mentioned above is readable straight from the ModelSim transcript without the need to inspect waveforms.



##### Author



Aleksa Pešić



