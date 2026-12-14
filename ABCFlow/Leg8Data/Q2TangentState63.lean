/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-2658313023 : ℚ) / 288230376151711744, (10633250531 : ℚ) / 1152921504606846976⟩, ⟨(-3823621971 : ℚ) / 576460752303423488, (1911810983 : ℚ) / 288230376151711744⟩, ⟨(-1013616269 : ℚ) / 144115188075855872, (8108930149 : ℚ) / 1152921504606846976⟩], ![⟨(-210338558509 : ℚ) / 1152921504606846976, (210338558005 : ℚ) / 1152921504606846976⟩, ⟨(-7555249049 : ℚ) / 144115188075855872, (944406131 : ℚ) / 18014398509481984⟩, ⟨(-1983243627 : ℚ) / 36028797018963968, (31731898031 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state63, box63⟩

end ABCFlow.Leg8Tangent.Q2
