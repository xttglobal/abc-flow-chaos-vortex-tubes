/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-8414285689345 : ℚ) / 1152921504606846976, (8414285688605 : ℚ) / 1152921504606846976⟩, ⟨(-67653554349 : ℚ) / 72057594037927936, (1082456869593 : ℚ) / 1152921504606846976⟩, ⟨(-329293379117 : ℚ) / 1152921504606846976, (329293379123 : ℚ) / 1152921504606846976⟩], ![⟨(-13465432120377 : ℚ) / 288230376151711744, (53861728483491 : ℚ) / 1152921504606846976⟩, ⟨(-6796258314095 : ℚ) / 1152921504606846976, (6796258314151 : ℚ) / 1152921504606846976⟩, ⟨(-2035635018429 : ℚ) / 1152921504606846976, (2035635018457 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state129, box129⟩

end ABCFlow.Leg7Tangent.Q3
