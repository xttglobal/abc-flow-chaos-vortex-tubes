/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-1095168373 : ℚ) / 576460752303423488, (136896041 : ℚ) / 72057594037927936⟩, ⟨(-97063663 : ℚ) / 1152921504606846976, (24265915 : ℚ) / 288230376151711744⟩, ⟨(-23866593 : ℚ) / 288230376151711744, (47733181 : ℚ) / 576460752303423488⟩], ![⟨(-32769359571 : ℚ) / 576460752303423488, (65538719125 : ℚ) / 1152921504606846976⟩, ⟨(-1195772775 : ℚ) / 576460752303423488, (2391545549 : ℚ) / 1152921504606846976⟩, ⟨(-1178850119 : ℚ) / 576460752303423488, (2357700233 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state61, box61⟩

end ABCFlow.Leg6Tangent.Q2
