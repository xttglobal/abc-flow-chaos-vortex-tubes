/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-3111 : ℚ) / 72057594037927936, (3111 : ℚ) / 72057594037927936⟩, ⟨(-621 : ℚ) / 18014398509481984, (19871 : ℚ) / 576460752303423488⟩, ⟨(-42409 : ℚ) / 1152921504606846976, (42409 : ℚ) / 1152921504606846976⟩], ![⟨(-2780985 : ℚ) / 288230376151711744, (5561969 : ℚ) / 576460752303423488⟩, ⟨(-2231049 : ℚ) / 288230376151711744, (8924197 : ℚ) / 1152921504606846976⟩, ⟨(-9533951 : ℚ) / 1152921504606846976, (18621 : ℚ) / 2251799813685248⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state6, box6⟩

end ABCFlow.Leg7Tangent.Q0
