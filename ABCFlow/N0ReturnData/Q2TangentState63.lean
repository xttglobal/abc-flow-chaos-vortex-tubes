/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-9484877171 : ℚ) / 1152921504606846976, (4742437425 : ℚ) / 576460752303423488⟩, ⟨(-3437125125 : ℚ) / 576460752303423488, (6874250243 : ℚ) / 1152921504606846976⟩, ⟨(-7218251751 : ℚ) / 1152921504606846976, (7218251751 : ℚ) / 1152921504606846976⟩], ![⟨(-12676469081 : ℚ) / 72057594037927936, (202823506141 : ℚ) / 1152921504606846976⟩, ⟨(-58091931027 : ℚ) / 1152921504606846976, (29045965515 : ℚ) / 576460752303423488⟩, ⟨(-60410630311 : ℚ) / 1152921504606846976, (30205315157 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state63, box63⟩

end ABCFlow.N0ReturnTangent.Q2
