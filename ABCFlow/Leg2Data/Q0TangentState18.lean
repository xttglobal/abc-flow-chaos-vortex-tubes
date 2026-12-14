/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-480663 : ℚ) / 1152921504606846976, (240335 : ℚ) / 576460752303423488⟩, ⟨(-47089 : ℚ) / 144115188075855872, (94177 : ℚ) / 288230376151711744⟩, ⟨(-50269 : ℚ) / 576460752303423488, (100537 : ℚ) / 1152921504606846976⟩], ![⟨(-60261071 : ℚ) / 576460752303423488, (60261073 : ℚ) / 576460752303423488⟩, ⟨(-47250835 : ℚ) / 576460752303423488, (11812709 : ℚ) / 144115188075855872⟩, ⟨(-24766813 : ℚ) / 1152921504606846976, (24766813 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state18, box18⟩

end ABCFlow.Leg2Tangent.Q0
