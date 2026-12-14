/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-1564027963 : ℚ) / 288230376151711744, (6256111737 : ℚ) / 1152921504606846976⟩, ⟨(-3517648549 : ℚ) / 576460752303423488, (3517648547 : ℚ) / 576460752303423488⟩, ⟨(-364556895 : ℚ) / 576460752303423488, (729113791 : ℚ) / 1152921504606846976⟩], ![⟨(-116097679121 : ℚ) / 1152921504606846976, (29024419787 : ℚ) / 288230376151711744⟩, ⟨(-7028958323 : ℚ) / 72057594037927936, (56231666579 : ℚ) / 576460752303423488⟩, ⟨(-11699780425 : ℚ) / 1152921504606846976, (5849890213 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state89, box89⟩

end ABCFlow.Leg6Tangent.Q3
