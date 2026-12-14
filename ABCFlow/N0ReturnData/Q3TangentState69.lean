/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-7399029985 : ℚ) / 576460752303423488, (14798060299 : ℚ) / 1152921504606846976⟩, ⟨(-21607563461 : ℚ) / 1152921504606846976, (1350472717 : ℚ) / 72057594037927936⟩, ⟨(-9220190073 : ℚ) / 576460752303423488, (18440380145 : ℚ) / 1152921504606846976⟩], ![⟨(-94550792283 : ℚ) / 576460752303423488, (189101583483 : ℚ) / 1152921504606846976⟩, ⟨(-170155243033 : ℚ) / 1152921504606846976, (85077621509 : ℚ) / 576460752303423488⟩, ⟨(-144287118771 : ℚ) / 1152921504606846976, (144287118771 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state69, box69⟩

end ABCFlow.N0ReturnTangent.Q3
