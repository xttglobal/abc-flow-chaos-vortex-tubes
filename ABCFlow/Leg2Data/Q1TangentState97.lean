/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-646580908665 : ℚ) / 1152921504606846976, (646580906385 : ℚ) / 1152921504606846976⟩, ⟨(-78736464189 : ℚ) / 1152921504606846976, (39368232091 : ℚ) / 576460752303423488⟩, ⟨(-1779674633 : ℚ) / 36028797018963968, (56949588259 : ℚ) / 1152921504606846976⟩], ![⟨(-2808042872021 : ℚ) / 576460752303423488, (5616085742451 : ℚ) / 1152921504606846976⟩, ⟨(-9789114193 : ℚ) / 18014398509481984, (313251654171 : ℚ) / 576460752303423488⟩, ⟨(-442145931157 : ℚ) / 1152921504606846976, (55268241395 : ℚ) / 144115188075855872⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state97, box97⟩

end ABCFlow.Leg2Tangent.Q1
