/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-740153 : ℚ) / 144115188075855872, (5921173 : ℚ) / 1152921504606846976⟩, ⟨(-4055603 : ℚ) / 1152921504606846976, (1013891 : ℚ) / 288230376151711744⟩, ⟨(-1063481 : ℚ) / 1152921504606846976, (1063481 : ℚ) / 1152921504606846976⟩], ![⟨(-1140703029 : ℚ) / 1152921504606846976, (1140703035 : ℚ) / 1152921504606846976⟩, ⟨(-737325117 : ℚ) / 1152921504606846976, (737325119 : ℚ) / 1152921504606846976⟩, ⟨(-73690171 : ℚ) / 576460752303423488, (73690171 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state31, box31⟩

end ABCFlow.Leg7Tangent.Q1
