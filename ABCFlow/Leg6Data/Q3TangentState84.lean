/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-4987769947 : ℚ) / 1152921504606846976, (4987769847 : ℚ) / 1152921504606846976⟩, ⟨(-15116585 : ℚ) / 4503599627370496, (3869845761 : ℚ) / 1152921504606846976⟩, ⟨(-365555127 : ℚ) / 288230376151711744, (731110255 : ℚ) / 576460752303423488⟩], ![⟨(-94286523273 : ℚ) / 1152921504606846976, (23571630825 : ℚ) / 288230376151711744⟩, ⟨(-61786738511 : ℚ) / 1152921504606846976, (61786738505 : ℚ) / 1152921504606846976⟩, ⟨(-5842454333 : ℚ) / 288230376151711744, (11684908667 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state84, box84⟩

end ABCFlow.Leg6Tangent.Q3
