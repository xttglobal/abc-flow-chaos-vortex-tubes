/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-2167384773 : ℚ) / 1152921504606846976, (2167385075 : ℚ) / 1152921504606846976⟩, ⟨(-429294013 : ℚ) / 576460752303423488, (429294017 : ℚ) / 576460752303423488⟩, ⟨(-174391765 : ℚ) / 288230376151711744, (348783529 : ℚ) / 576460752303423488⟩], ![⟨(-98483412185 : ℚ) / 1152921504606846976, (24620853165 : ℚ) / 288230376151711744⟩, ⟨(-2248462093 : ℚ) / 288230376151711744, (2248462095 : ℚ) / 288230376151711744⟩, ⟨(-6831800507 : ℚ) / 1152921504606846976, (6831800507 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state56, box56⟩

end ABCFlow.Leg8Tangent.Q3
