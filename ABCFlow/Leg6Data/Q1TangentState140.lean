/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State140
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box140 : Fin 2 → JetChecker.Box := ![![⟨(-580215591921 : ℚ) / 1152921504606846976, (290107796789 : ℚ) / 576460752303423488⟩, ⟨(-155578252539 : ℚ) / 1152921504606846976, (155578252655 : ℚ) / 1152921504606846976⟩, ⟨(-50262973535 : ℚ) / 288230376151711744, (100525947075 : ℚ) / 576460752303423488⟩], ![⟨(-3283733655625 : ℚ) / 576460752303423488, (6567467309527 : ℚ) / 1152921504606846976⟩, ⟨(-1099290698195 : ℚ) / 1152921504606846976, (1099290698119 : ℚ) / 1152921504606846976⟩, ⟨(-1263122563549 : ℚ) / 1152921504606846976, (631561281771 : ℚ) / 576460752303423488⟩]]

def state140 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state140, box140⟩

end ABCFlow.Leg6Tangent.Q1
