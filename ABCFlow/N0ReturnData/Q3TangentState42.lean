/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-4666061 : ℚ) / 72057594037927936, (74657017 : ℚ) / 1152921504606846976⟩, ⟨(-17818263 : ℚ) / 1152921504606846976, (17818279 : ℚ) / 1152921504606846976⟩, ⟨(-11258417 : ℚ) / 1152921504606846976, (11258417 : ℚ) / 1152921504606846976⟩], ![⟨(-9233267929 : ℚ) / 1152921504606846976, (9233267791 : ℚ) / 1152921504606846976⟩, ⟨(-1246615997 : ℚ) / 1152921504606846976, (1246615983 : ℚ) / 1152921504606846976⟩, ⟨(-460699847 : ℚ) / 1152921504606846976, (460699849 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state42, box42⟩

end ABCFlow.N0ReturnTangent.Q3
