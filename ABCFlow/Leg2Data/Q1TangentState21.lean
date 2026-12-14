/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-761735 : ℚ) / 1152921504606846976, (761735 : ℚ) / 1152921504606846976⟩, ⟨(-154611 : ℚ) / 288230376151711744, (618437 : ℚ) / 1152921504606846976⟩, ⟨(-63571 : ℚ) / 576460752303423488, (63571 : ℚ) / 576460752303423488⟩], ![⟨(-23503103 : ℚ) / 144115188075855872, (188024819 : ℚ) / 1152921504606846976⟩, ⟨(-152826693 : ℚ) / 1152921504606846976, (152826691 : ℚ) / 1152921504606846976⟩, ⟨(-1858313 : ℚ) / 72057594037927936, (14866505 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state21, box21⟩

end ABCFlow.Leg2Tangent.Q1
