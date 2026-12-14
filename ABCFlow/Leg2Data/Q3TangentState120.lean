/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2039767221099 : ℚ) / 1152921504606846976, (2039767221055 : ℚ) / 1152921504606846976⟩, ⟨(-911512228385 : ℚ) / 1152921504606846976, (911512228409 : ℚ) / 1152921504606846976⟩, ⟨(-79649021885 : ℚ) / 288230376151711744, (159298043777 : ℚ) / 576460752303423488⟩], ![⟨(-3607773915147 : ℚ) / 288230376151711744, (7215547829947 : ℚ) / 576460752303423488⟩, ⟨(-6313283502115 : ℚ) / 1152921504606846976, (3156641751041 : ℚ) / 576460752303423488⟩, ⟨(-1085566396869 : ℚ) / 576460752303423488, (1085566396857 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state120, box120⟩

end ABCFlow.Leg2Tangent.Q3
