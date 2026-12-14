/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-210777860803 : ℚ) / 288230376151711744, (421555717985 : ℚ) / 576460752303423488⟩, ⟨(-258941179577 : ℚ) / 1152921504606846976, (258941179585 : ℚ) / 1152921504606846976⟩, ⟨(-27476379639 : ℚ) / 288230376151711744, (13738189819 : ℚ) / 144115188075855872⟩], ![⟨(-6521259847727 : ℚ) / 1152921504606846976, (6521259848511 : ℚ) / 1152921504606846976⟩, ⟨(-873326342751 : ℚ) / 576460752303423488, (218331585687 : ℚ) / 144115188075855872⟩, ⟨(-699282777601 : ℚ) / 1152921504606846976, (699282777603 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state103, box103⟩

end ABCFlow.Leg7Tangent.Q1
