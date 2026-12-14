/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-220337 : ℚ) / 1152921504606846976, (27543 : ℚ) / 144115188075855872⟩, ⟨(-156685 : ℚ) / 1152921504606846976, (78341 : ℚ) / 576460752303423488⟩, ⟨(-92463 : ℚ) / 1152921504606846976, (46233 : ℚ) / 576460752303423488⟩], ![⟨(-29871627 : ℚ) / 576460752303423488, (29871629 : ℚ) / 576460752303423488⟩, ⟨(-5326823 : ℚ) / 144115188075855872, (21307293 : ℚ) / 576460752303423488⟩, ⟨(-25216829 : ℚ) / 1152921504606846976, (25216831 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state13, box13⟩

end ABCFlow.Leg3Tangent.Q1
