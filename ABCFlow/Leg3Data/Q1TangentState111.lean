/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-280882175511 : ℚ) / 1152921504606846976, (280882176275 : ℚ) / 1152921504606846976⟩, ⟨(-316165487339 : ℚ) / 1152921504606846976, (316165487345 : ℚ) / 1152921504606846976⟩, ⟨(-140015316617 : ℚ) / 576460752303423488, (280030633249 : ℚ) / 1152921504606846976⟩], ![⟨(-148704574973 : ℚ) / 72057594037927936, (297409150045 : ℚ) / 144115188075855872⟩, ⟨(-2386625958521 : ℚ) / 1152921504606846976, (2386625958515 : ℚ) / 1152921504606846976⟩, ⟨(-1016310319183 : ℚ) / 576460752303423488, (2032620638371 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state111, box111⟩

end ABCFlow.Leg3Tangent.Q1
