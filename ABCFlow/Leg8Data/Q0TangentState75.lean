/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-44273576719 : ℚ) / 1152921504606846976, (44273576495 : ℚ) / 1152921504606846976⟩, ⟨(-21103526611 : ℚ) / 576460752303423488, (42207053215 : ℚ) / 1152921504606846976⟩, ⟨(-40646021167 : ℚ) / 1152921504606846976, (40646021163 : ℚ) / 1152921504606846976⟩], ![⟨(-45292156185 : ℚ) / 144115188075855872, (362337250747 : ℚ) / 1152921504606846976⟩, ⟨(-38334701597 : ℚ) / 144115188075855872, (306677612789 : ℚ) / 1152921504606846976⟩, ⟨(-146839708213 : ℚ) / 576460752303423488, (293679416427 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state75, box75⟩

end ABCFlow.Leg8Tangent.Q0
