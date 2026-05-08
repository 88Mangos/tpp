# TPP: Tiny C++ Build System Orchestrator

Given an entry point, `tpp` creates the desired executable by reading the file, finding `#include` directives, searching for the appropriate directives, and then builds a DAG and compiles the whole thing. 

Basically avoiding writing Makefiles for days.

```sh
# example execution
tpp run main.cpp --flags="O3"
```
Ideally, `tpp` will be able to build itself :-)