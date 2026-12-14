/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-9850323 : ℚ) / 1152921504606846976, (4925187 : ℚ) / 576460752303423488⟩, ⟨(-2337423 : ℚ) / 576460752303423488, (1168719 : ℚ) / 288230376151711744⟩, ⟨(-392981 : ℚ) / 288230376151711744, (1571925 : ℚ) / 1152921504606846976⟩], ![⟨(-2109836691 : ℚ) / 1152921504606846976, (1054918311 : ℚ) / 576460752303423488⟩, ⟨(-433181659 : ℚ) / 576460752303423488, (433181643 : ℚ) / 576460752303423488⟩, ⟨(-193853235 : ℚ) / 1152921504606846976, (193853233 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state34, box34⟩

end ABCFlow.Leg4Tangent.Q1
