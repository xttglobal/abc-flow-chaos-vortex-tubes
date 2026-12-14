/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-747431304641 : ℚ) / 1152921504606846976, (747431309859 : ℚ) / 1152921504606846976⟩, ⟨(-7235523505 : ℚ) / 288230376151711744, (14471047075 : ℚ) / 576460752303423488⟩, ⟨(-7275494135 : ℚ) / 576460752303423488, (7275494135 : ℚ) / 576460752303423488⟩], ![⟨(-2989576457407 : ℚ) / 288230376151711744, (5979152912237 : ℚ) / 576460752303423488⟩, ⟨(-165591643861 : ℚ) / 576460752303423488, (331183287635 : ℚ) / 1152921504606846976⟩, ⟨(-96281821531 : ℚ) / 1152921504606846976, (48140910765 : ℚ) / 576460752303423488⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state121, box121⟩

end ABCFlow.Leg6Tangent.Q1
