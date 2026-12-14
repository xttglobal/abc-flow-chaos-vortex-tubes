/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-111187323 : ℚ) / 576460752303423488, (222374737 : ℚ) / 1152921504606846976⟩, ⟨(-46121807 : ℚ) / 1152921504606846976, (11530455 : ℚ) / 288230376151711744⟩, ⟨(-37622963 : ℚ) / 1152921504606846976, (2351435 : ℚ) / 72057594037927936⟩], ![⟨(-21594966809 : ℚ) / 1152921504606846976, (21594966505 : ℚ) / 1152921504606846976⟩, ⟨(-99514339 : ℚ) / 72057594037927936, (1592229413 : ℚ) / 1152921504606846976⟩, ⟨(-824572771 : ℚ) / 1152921504606846976, (206143193 : ℚ) / 288230376151711744⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state47, box47⟩

end ABCFlow.N0ReturnTangent.Q3
