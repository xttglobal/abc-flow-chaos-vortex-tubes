/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5398646173 : ℚ) / 1152921504606846976, (5398647695 : ℚ) / 1152921504606846976⟩, ⟨(-2814290597 : ℚ) / 1152921504606846976, (2814290595 : ℚ) / 1152921504606846976⟩, ⟨(-409321463 : ℚ) / 144115188075855872, (409321463 : ℚ) / 144115188075855872⟩], ![⟨(-89080967053 : ℚ) / 576460752303423488, (44540483917 : ℚ) / 288230376151711744⟩, ⟨(-14781795599 : ℚ) / 576460752303423488, (29563591201 : ℚ) / 1152921504606846976⟩, ⟨(-4223529135 : ℚ) / 144115188075855872, (33788233077 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state61, box61⟩

end ABCFlow.Leg3Tangent.Q1
