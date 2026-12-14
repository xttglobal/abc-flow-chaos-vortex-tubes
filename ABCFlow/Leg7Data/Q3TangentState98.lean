/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-265313900509 : ℚ) / 288230376151711744, (1061255600841 : ℚ) / 1152921504606846976⟩, ⟨(-8182173581 : ℚ) / 72057594037927936, (130914777301 : ℚ) / 1152921504606846976⟩, ⟨(-23444128781 : ℚ) / 288230376151711744, (93776515123 : ℚ) / 1152921504606846976⟩], ![⟨(-2091009979515 : ℚ) / 288230376151711744, (8364039922351 : ℚ) / 1152921504606846976⟩, ⟨(-119036199329 : ℚ) / 144115188075855872, (476144797309 : ℚ) / 576460752303423488⟩, ⟨(-665527080131 : ℚ) / 1152921504606846976, (332763540073 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state98, box98⟩

end ABCFlow.Leg7Tangent.Q3
