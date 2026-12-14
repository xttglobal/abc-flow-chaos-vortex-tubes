/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-12247570677 : ℚ) / 1152921504606846976, (191368279 : ℚ) / 18014398509481984⟩, ⟨(-7806477953 : ℚ) / 576460752303423488, (15612955901 : ℚ) / 1152921504606846976⟩, ⟨(-14138489321 : ℚ) / 1152921504606846976, (3534622331 : ℚ) / 288230376151711744⟩], ![⟨(-185752178519 : ℚ) / 1152921504606846976, (185752177935 : ℚ) / 1152921504606846976⟩, ⟨(-133334651829 : ℚ) / 1152921504606846976, (66667325913 : ℚ) / 576460752303423488⟩, ⟨(-29995627465 : ℚ) / 288230376151711744, (59991254931 : ℚ) / 576460752303423488⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state68, box68⟩

end ABCFlow.Leg2Tangent.Q1
