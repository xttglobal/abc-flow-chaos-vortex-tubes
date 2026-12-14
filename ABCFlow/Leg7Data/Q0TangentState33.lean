/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9467695 : ℚ) / 1152921504606846976, (1183457 : ℚ) / 144115188075855872⟩, ⟨(-5598803 : ℚ) / 1152921504606846976, (5598761 : ℚ) / 1152921504606846976⟩, ⟨(-840327 : ℚ) / 576460752303423488, (1680653 : ℚ) / 1152921504606846976⟩], ![⟨(-852631899 : ℚ) / 576460752303423488, (1705263797 : ℚ) / 1152921504606846976⟩, ⟨(-57198139 : ℚ) / 72057594037927936, (915170233 : ℚ) / 1152921504606846976⟩, ⟨(-49268293 : ℚ) / 288230376151711744, (197073173 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state33, box33⟩

end ABCFlow.Leg7Tangent.Q0
