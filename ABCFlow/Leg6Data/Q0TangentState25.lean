/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-5713515 : ℚ) / 576460752303423488, (2856757 : ℚ) / 288230376151711744⟩, ⟨(-7148683 : ℚ) / 1152921504606846976, (3574341 : ℚ) / 576460752303423488⟩, ⟨(-962947 : ℚ) / 288230376151711744, (962947 : ℚ) / 288230376151711744⟩], ![⟨(-171981163 : ℚ) / 1152921504606846976, (42995285 : ℚ) / 288230376151711744⟩, ⟨(-55633945 : ℚ) / 576460752303423488, (27816969 : ℚ) / 288230376151711744⟩, ⟨(-34899657 : ℚ) / 576460752303423488, (69799313 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state25, box25⟩

end ABCFlow.Leg6Tangent.Q0
