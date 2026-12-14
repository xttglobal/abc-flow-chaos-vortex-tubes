/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-42225940623 : ℚ) / 1152921504606846976, (5278242621 : ℚ) / 144115188075855872⟩, ⟨(-33404890255 : ℚ) / 1152921504606846976, (2087805667 : ℚ) / 72057594037927936⟩, ⟨(-31700085 : ℚ) / 144115188075855872, (253600677 : ℚ) / 1152921504606846976⟩], ![⟨(-174822212945 : ℚ) / 288230376151711744, (699288852007 : ℚ) / 1152921504606846976⟩, ⟨(-533441556491 : ℚ) / 1152921504606846976, (533441556717 : ℚ) / 1152921504606846976⟩, ⟨(-3719669283 : ℚ) / 1152921504606846976, (1859834641 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state102, box102⟩

end ABCFlow.Leg6Tangent.Q2
