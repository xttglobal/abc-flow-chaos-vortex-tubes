/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-5854807979 : ℚ) / 576460752303423488, (365925527 : ℚ) / 36028797018963968⟩, ⟨(-5621759969 : ℚ) / 576460752303423488, (11243519945 : ℚ) / 1152921504606846976⟩, ⟨(-4912027133 : ℚ) / 576460752303423488, (1228006783 : ℚ) / 144115188075855872⟩], ![⟨(-205256034311 : ℚ) / 1152921504606846976, (102628017753 : ℚ) / 576460752303423488⟩, ⟨(-22751106961 : ℚ) / 288230376151711744, (11375553481 : ℚ) / 144115188075855872⟩, ⟨(-79113714107 : ℚ) / 1152921504606846976, (79113714109 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state65, box65⟩

end ABCFlow.N0ReturnTangent.Q1
