/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-4652585461375 : ℚ) / 1152921504606846976, (4652585460137 : ℚ) / 1152921504606846976⟩, ⟨(-337053266819 : ℚ) / 576460752303423488, (674106533651 : ℚ) / 1152921504606846976⟩, ⟨(-190221097483 : ℚ) / 1152921504606846976, (190221097493 : ℚ) / 1152921504606846976⟩], ![⟨(-32692674518145 : ℚ) / 1152921504606846976, (32692674517379 : ℚ) / 1152921504606846976⟩, ⟨(-4642979357145 : ℚ) / 1152921504606846976, (1160744839285 : ℚ) / 288230376151711744⟩, ⟨(-1289090670363 : ℚ) / 1152921504606846976, (644545335181 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state126, box126⟩

end ABCFlow.Leg2Tangent.Q1
