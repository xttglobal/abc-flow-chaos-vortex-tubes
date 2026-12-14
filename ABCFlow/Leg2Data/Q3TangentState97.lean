/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-653437011181 : ℚ) / 1152921504606846976, (326718505603 : ℚ) / 576460752303423488⟩, ⟨(-79530341925 : ℚ) / 1152921504606846976, (79530341925 : ℚ) / 1152921504606846976⟩, ⟨(-28780506725 : ℚ) / 576460752303423488, (57561013453 : ℚ) / 1152921504606846976⟩], ![⟨(-5687826088841 : ℚ) / 1152921504606846976, (5687826085983 : ℚ) / 1152921504606846976⟩, ⟨(-634702072901 : ℚ) / 1152921504606846976, (158675518227 : ℚ) / 288230376151711744⟩, ⟨(-28020072899 : ℚ) / 72057594037927936, (224160583187 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state97, box97⟩

end ABCFlow.Leg2Tangent.Q3
