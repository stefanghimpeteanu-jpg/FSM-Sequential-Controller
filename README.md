# FSM-Sequential-Controller
Controler secvențial bazat pe automat cu stări finite (FSM) proiectat în SystemVerilog pentru FPGA, care include divizor de frecvență, numărător, bistabil și testbench de simulare.
# Controler FSM Secvențial (SystemVerilog / FPGA)

Sistem digital secvențial ierarhic proiectat și verificat în SystemVerilog pentru platforme FPGA, bazat pe un automat cu stări finite (FSM), divizor de frecvență, numărător și bistabil, însoțit de un testbench complet pentru simulare.

## Ierarhia Modulelor

- `top.sv` — Modulul principal care interconectează divizorul de frecvență, automatul FSM, numărătorul, bistabilul și logica combinațională.
- `fsm.sv` — Automatul cu stări finite (FSM) care gestionează tranzițiile dintre stări și semnalele de control.
- `freq_div.sv` — Divizor de frecvență care generează tactul necesar actualizării secvențiale a stărilor.
- `counter.sv` — Numărător secvențial pentru contorizarea ciclurilor de timp sau a evenimentelor.
- `flipflop.sv` — Bistabil de tip D utilizat pentru sincronizarea și memorarea unui bit de stare.
- `or_gate.sv` — Poartă logică SAU (OR) pentru combinarea condițiilor de control sau reset.
- `testbench.sv` — Modul de testare (simulare) care instanțiază `top` și verifică generarea semnalului de ceas, resetul și tranzițiile de stare.

## Tehnologii Utilizate
- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
