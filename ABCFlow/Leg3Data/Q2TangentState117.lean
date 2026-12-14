/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-966516652947 : ℚ) / 1152921504606846976, (966516652037 : ℚ) / 1152921504606846976⟩, ⟨(-686393548493 : ℚ) / 1152921504606846976, (85799193561 : ℚ) / 144115188075855872⟩, ⟨(-145279609211 : ℚ) / 576460752303423488, (145279609213 : ℚ) / 576460752303423488⟩], ![⟨(-922950929317 : ℚ) / 144115188075855872, (3691803717323 : ℚ) / 576460752303423488⟩, ⟨(-5073348894757 : ℚ) / 1152921504606846976, (5073348894751 : ℚ) / 1152921504606846976⟩, ⟨(-2109471888489 : ℚ) / 1152921504606846976, (2109471888489 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state117, box117⟩

end ABCFlow.Leg3Tangent.Q2
