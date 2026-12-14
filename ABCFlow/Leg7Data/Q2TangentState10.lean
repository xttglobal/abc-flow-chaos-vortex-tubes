/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-128167 : ℚ) / 1152921504606846976, (128169 : ℚ) / 1152921504606846976⟩, ⟨(-109255 : ℚ) / 1152921504606846976, (109255 : ℚ) / 1152921504606846976⟩, ⟨(-41041 : ℚ) / 576460752303423488, (20521 : ℚ) / 288230376151711744⟩], ![⟨(-29093925 : ℚ) / 1152921504606846976, (14546963 : ℚ) / 576460752303423488⟩, ⟨(-12442625 : ℚ) / 576460752303423488, (24885253 : ℚ) / 1152921504606846976⟩, ⟨(-18737435 : ℚ) / 1152921504606846976, (18737437 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state10, box10⟩

end ABCFlow.Leg7Tangent.Q2
