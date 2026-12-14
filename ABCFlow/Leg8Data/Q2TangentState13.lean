/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-271517 : ℚ) / 1152921504606846976, (271517 : ℚ) / 1152921504606846976⟩, ⟨(-96433 : ℚ) / 576460752303423488, (192865 : ℚ) / 1152921504606846976⟩, ⟨(-113851 : ℚ) / 1152921504606846976, (28463 : ℚ) / 288230376151711744⟩], ![⟨(-29932099 : ℚ) / 576460752303423488, (29932103 : ℚ) / 576460752303423488⟩, ⟨(-21326799 : ℚ) / 576460752303423488, (42653593 : ℚ) / 1152921504606846976⟩, ⟨(-3155905 : ℚ) / 144115188075855872, (12623621 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state13, box13⟩

end ABCFlow.Leg8Tangent.Q2
