/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-30956683 : ℚ) / 4503599627370496, (3962455359 : ℚ) / 576460752303423488⟩, ⟨(-4921769919 : ℚ) / 576460752303423488, (4921769917 : ℚ) / 576460752303423488⟩, ⟨(-228572303 : ℚ) / 576460752303423488, (457144607 : ℚ) / 1152921504606846976⟩], ![⟨(-144823430975 : ℚ) / 1152921504606846976, (36205857751 : ℚ) / 288230376151711744⟩, ⟨(-157401015251 : ℚ) / 1152921504606846976, (157401015237 : ℚ) / 1152921504606846976⟩, ⟨(-7347052633 : ℚ) / 1152921504606846976, (3673526317 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state92, box92⟩

end ABCFlow.Leg6Tangent.Q3
