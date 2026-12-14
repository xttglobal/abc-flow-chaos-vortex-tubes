/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-11427579 : ℚ) / 1152921504606846976, (2856891 : ℚ) / 288230376151711744⟩, ⟨(-7147619 : ℚ) / 1152921504606846976, (3573805 : ℚ) / 576460752303423488⟩, ⟨(-3852497 : ℚ) / 1152921504606846976, (1926249 : ℚ) / 576460752303423488⟩], ![⟨(-42997669 : ℚ) / 288230376151711744, (85995347 : ℚ) / 576460752303423488⟩, ⟨(-55629017 : ℚ) / 576460752303423488, (111258065 : ℚ) / 1152921504606846976⟩, ⟨(-17453459 : ℚ) / 288230376151711744, (69813837 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state25, box25⟩

end ABCFlow.Leg6Tangent.Q1
