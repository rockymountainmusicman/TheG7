# Notes
DSP: Source/dsp/G7Dsp.h (JUCE-free), tested by tests/DspTest.cpp. Four op-amp stages (pre-emphasis input, Level, seven bands,
de-emphasis output), each solved by modified nodal analysis with trapezoidal capacitors; matrices rebuilt when a slider moves.
The same files (minus createPluginFilter) are in TheWorkshop/Source/effects/g7: keep them in step.
