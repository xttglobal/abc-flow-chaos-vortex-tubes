/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-58630815695 : ℚ) / 288230376151711744, (234523264615 : ℚ) / 1152921504606846976⟩, ⟨(-6890551063 : ℚ) / 288230376151711744, (27562204531 : ℚ) / 1152921504606846976⟩, ⟨(-411637627 : ℚ) / 576460752303423488, (823275253 : ℚ) / 1152921504606846976⟩], ![⟨(-3812584531531 : ℚ) / 1152921504606846976, (1906292265623 : ℚ) / 576460752303423488⟩, ⟨(-433695991377 : ℚ) / 1152921504606846976, (108423997843 : ℚ) / 288230376151711744⟩, ⟨(-7277830527 : ℚ) / 1152921504606846976, (7277830527 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state112, box112⟩

end ABCFlow.Leg6Tangent.Q0
