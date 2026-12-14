/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-49777 : ℚ) / 1152921504606846976, (3111 : ℚ) / 72057594037927936⟩, ⟨(-39745 : ℚ) / 1152921504606846976, (621 : ℚ) / 18014398509481984⟩, ⟨(-5301 : ℚ) / 144115188075855872, (42407 : ℚ) / 1152921504606846976⟩], ![⟨(-11122823 : ℚ) / 1152921504606846976, (11122821 : ℚ) / 1152921504606846976⟩, ⟨(-8924449 : ℚ) / 1152921504606846976, (278889 : ℚ) / 36028797018963968⟩, ⟨(-9533517 : ℚ) / 1152921504606846976, (2383379 : ℚ) / 288230376151711744⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state6, box6⟩

end ABCFlow.Leg7Tangent.Q1
