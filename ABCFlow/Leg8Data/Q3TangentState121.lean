/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-3116353360467 : ℚ) / 1152921504606846976, (3116353360805 : ℚ) / 1152921504606846976⟩, ⟨(-1176646495149 : ℚ) / 1152921504606846976, (1176646495107 : ℚ) / 1152921504606846976⟩, ⟨(-407392713583 : ℚ) / 1152921504606846976, (101848178389 : ℚ) / 288230376151711744⟩], ![⟨(-4738804363097 : ℚ) / 288230376151711744, (4738804363179 : ℚ) / 288230376151711744⟩, ⟨(-3508803502651 : ℚ) / 576460752303423488, (7017607005343 : ℚ) / 1152921504606846976⟩, ⟨(-2391728155313 : ℚ) / 1152921504606846976, (2391728155331 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state121, box121⟩

end ABCFlow.Leg8Tangent.Q3
