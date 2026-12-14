/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-792305 : ℚ) / 18014398509481984, (12676845 : ℚ) / 288230376151711744⟩, ⟨(-7683455 : ℚ) / 576460752303423488, (15366871 : ℚ) / 1152921504606846976⟩, ⟨(-7890531 : ℚ) / 1152921504606846976, (7890531 : ℚ) / 1152921504606846976⟩], ![⟨(-1699847997 : ℚ) / 288230376151711744, (3399695997 : ℚ) / 576460752303423488⟩, ⟨(-1431730231 : ℚ) / 1152921504606846976, (1431730235 : ℚ) / 1152921504606846976⟩, ⟨(-451144401 : ℚ) / 1152921504606846976, (225572201 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state40, box40⟩

end ABCFlow.Leg7Tangent.Q0
