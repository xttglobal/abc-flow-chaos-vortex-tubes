/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-58605 : ℚ) / 576460752303423488, (58605 : ℚ) / 576460752303423488⟩, ⟨(-25049 : ℚ) / 288230376151711744, (100195 : ℚ) / 1152921504606846976⟩, ⟨(-37353 : ℚ) / 576460752303423488, (37353 : ℚ) / 576460752303423488⟩], ![⟨(-3678103 : ℚ) / 144115188075855872, (29424821 : ℚ) / 1152921504606846976⟩, ⟨(-25264451 : ℚ) / 1152921504606846976, (25264449 : ℚ) / 1152921504606846976⟩, ⟨(-4722737 : ℚ) / 288230376151711744, (4722737 : ℚ) / 288230376151711744⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state10, box10⟩

end ABCFlow.Leg2Tangent.Q1
