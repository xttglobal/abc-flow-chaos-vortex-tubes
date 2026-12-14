/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-23035992817 : ℚ) / 1152921504606846976, (23035992813 : ℚ) / 1152921504606846976⟩, ⟨(-963516399 : ℚ) / 36028797018963968, (30832524771 : ℚ) / 1152921504606846976⟩, ⟨(-368127233 : ℚ) / 18014398509481984, (11780071457 : ℚ) / 576460752303423488⟩], ![⟨(-240709505467 : ℚ) / 1152921504606846976, (120354752443 : ℚ) / 576460752303423488⟩, ⟨(-32659886039 : ℚ) / 144115188075855872, (261279088309 : ℚ) / 1152921504606846976⟩, ⟨(-99191362217 : ℚ) / 576460752303423488, (198382724429 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state73, box73⟩

end ABCFlow.Leg2Tangent.Q3
