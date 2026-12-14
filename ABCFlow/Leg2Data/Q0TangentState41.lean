/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-27814297 : ℚ) / 576460752303423488, (27814277 : ℚ) / 576460752303423488⟩, ⟨(-7049405 : ℚ) / 576460752303423488, (7049397 : ℚ) / 576460752303423488⟩, ⟨(-8301797 : ℚ) / 1152921504606846976, (8301799 : ℚ) / 1152921504606846976⟩], ![⟨(-7746017315 : ℚ) / 1152921504606846976, (7746017345 : ℚ) / 1152921504606846976⟩, ⟨(-1195404295 : ℚ) / 1152921504606846976, (149425537 : ℚ) / 144115188075855872⟩, ⟨(-205862639 : ℚ) / 576460752303423488, (205862639 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state41, box41⟩

end ABCFlow.Leg2Tangent.Q0
