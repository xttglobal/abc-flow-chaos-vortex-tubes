/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-274590013563 : ℚ) / 1152921504606846976, (34323751759 : ℚ) / 144115188075855872⟩, ⟨(-68175827267 : ℚ) / 288230376151711744, (272703309079 : ℚ) / 1152921504606846976⟩, ⟨(-122192958713 : ℚ) / 576460752303423488, (244385917401 : ℚ) / 1152921504606846976⟩], ![⟨(-2372132468477 : ℚ) / 1152921504606846976, (1186066233589 : ℚ) / 576460752303423488⟩, ⟨(-520002878933 : ℚ) / 288230376151711744, (1040005757879 : ℚ) / 576460752303423488⟩, ⟨(-1780430404267 : ℚ) / 1152921504606846976, (1780430404227 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state110, box110⟩

end ABCFlow.Leg3Tangent.Q3
