/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-1339075209 : ℚ) / 576460752303423488, (1339075155 : ℚ) / 576460752303423488⟩, ⟨(-2366493 : ℚ) / 18014398509481984, (37863887 : ℚ) / 288230376151711744⟩, ⟨(-128575343 : ℚ) / 1152921504606846976, (128575335 : ℚ) / 1152921504606846976⟩], ![⟨(-79362074207 : ℚ) / 1152921504606846976, (79362074187 : ℚ) / 1152921504606846976⟩, ⟨(-3249541267 : ℚ) / 1152921504606846976, (3249541265 : ℚ) / 1152921504606846976⟩, ⟨(-2760424035 : ℚ) / 1152921504606846976, (2760424031 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state63, box63⟩

end ABCFlow.Leg6Tangent.Q2
