/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-138431 : ℚ) / 288230376151711744, (138431 : ℚ) / 288230376151711744⟩, ⟨(-444049 : ℚ) / 1152921504606846976, (444045 : ℚ) / 1152921504606846976⟩, ⟨(-13217 : ℚ) / 144115188075855872, (105735 : ℚ) / 1152921504606846976⟩], ![⟨(-69116689 : ℚ) / 576460752303423488, (138233375 : ℚ) / 1152921504606846976⟩, ⟨(-3465749 : ℚ) / 36028797018963968, (55451983 : ℚ) / 576460752303423488⟩, ⟨(-12826633 : ℚ) / 576460752303423488, (25653267 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state19, box19⟩

end ABCFlow.Leg2Tangent.Q1
