/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-522429215683 : ℚ) / 144115188075855872, (2089716861709 : ℚ) / 576460752303423488⟩, ⟨(-620838566671 : ℚ) / 1152921504606846976, (620838566669 : ℚ) / 1152921504606846976⟩, ⟨(-176953360183 : ℚ) / 1152921504606846976, (176953360185 : ℚ) / 1152921504606846976⟩], ![⟨(-15694794367019 : ℚ) / 576460752303423488, (31389588734297 : ℚ) / 1152921504606846976⟩, ⟨(-4569097566837 : ℚ) / 1152921504606846976, (2284548783417 : ℚ) / 576460752303423488⟩, ⟨(-640638786425 : ℚ) / 576460752303423488, (640638786425 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state126, box126⟩

end ABCFlow.Leg3Tangent.Q2
