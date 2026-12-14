/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-239966085 : ℚ) / 288230376151711744, (959863237 : ℚ) / 1152921504606846976⟩, ⟨(-32354531 : ℚ) / 144115188075855872, (258836225 : ℚ) / 1152921504606846976⟩, ⟨(-113274907 : ℚ) / 576460752303423488, (113274907 : ℚ) / 576460752303423488⟩], ![⟨(-3961369875 : ℚ) / 72057594037927936, (63381918045 : ℚ) / 1152921504606846976⟩, ⟨(-4116788493 : ℚ) / 1152921504606846976, (257299281 : ℚ) / 72057594037927936⟩, ⟨(-2928890295 : ℚ) / 1152921504606846976, (366111287 : ℚ) / 144115188075855872⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state53, box53⟩

end ABCFlow.Leg7Tangent.Q0
