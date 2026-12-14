/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1398155575 : ℚ) / 1152921504606846976, (699078353 : ℚ) / 576460752303423488⟩, ⟨(-490543637 : ℚ) / 1152921504606846976, (490543639 : ℚ) / 1152921504606846976⟩, ⟨(-6211385 : ℚ) / 18014398509481984, (397528641 : ℚ) / 1152921504606846976⟩], ![⟨(-20581617001 : ℚ) / 288230376151711744, (82326467951 : ℚ) / 1152921504606846976⟩, ⟨(-6282946411 : ℚ) / 1152921504606846976, (3141473205 : ℚ) / 576460752303423488⟩, ⟨(-1155778791 : ℚ) / 288230376151711744, (4623115163 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state55, box55⟩

end ABCFlow.Leg2Tangent.Q2
