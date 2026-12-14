/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2720560641559 : ℚ) / 1152921504606846976, (680140159831 : ℚ) / 288230376151711744⟩, ⟨(-1431440146429 : ℚ) / 1152921504606846976, (1431440146399 : ℚ) / 1152921504606846976⟩, ⟨(-142404863609 : ℚ) / 288230376151711744, (569619454417 : ℚ) / 1152921504606846976⟩], ![⟨(-8731136792273 : ℚ) / 576460752303423488, (17462273584757 : ℚ) / 1152921504606846976⟩, ⟨(-8985007520581 : ℚ) / 1152921504606846976, (8985007520603 : ℚ) / 1152921504606846976⟩, ⟨(-3518561111253 : ℚ) / 1152921504606846976, (3518561111269 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state120, box120⟩

end ABCFlow.Leg7Tangent.Q1
