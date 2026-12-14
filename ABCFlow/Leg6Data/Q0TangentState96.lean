/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-12899853851 : ℚ) / 1152921504606846976, (12899853831 : ℚ) / 1152921504606846976⟩, ⟨(-7643305691 : ℚ) / 576460752303423488, (15286611545 : ℚ) / 1152921504606846976⟩, ⟨(-75989561 : ℚ) / 288230376151711744, (303958241 : ℚ) / 1152921504606846976⟩], ![⟨(-226543306449 : ℚ) / 1152921504606846976, (226543306383 : ℚ) / 1152921504606846976⟩, ⟨(-244347851693 : ℚ) / 1152921504606846976, (122173925845 : ℚ) / 576460752303423488⟩, ⟨(-1209394319 : ℚ) / 288230376151711744, (2418788637 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state96, box96⟩

end ABCFlow.Leg6Tangent.Q0
