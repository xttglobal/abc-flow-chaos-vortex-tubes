/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State133
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box133 : Fin 2 → JetChecker.Box := ![![⟨(-209566911343 : ℚ) / 576460752303423488, (419133821799 : ℚ) / 1152921504606846976⟩, ⟨(-17243833973 : ℚ) / 144115188075855872, (68975335891 : ℚ) / 576460752303423488⟩, ⟨(-21398968353 : ℚ) / 288230376151711744, (42797936707 : ℚ) / 576460752303423488⟩], ![⟨(-2989898141509 : ℚ) / 576460752303423488, (5979796282795 : ℚ) / 1152921504606846976⟩, ⟨(-552880653905 : ℚ) / 576460752303423488, (1105761307773 : ℚ) / 1152921504606846976⟩, ⟨(-269762772603 : ℚ) / 576460752303423488, (539525545201 : ℚ) / 1152921504606846976⟩]]

def state133 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state133, box133⟩

end ABCFlow.Leg6Tangent.Q3
