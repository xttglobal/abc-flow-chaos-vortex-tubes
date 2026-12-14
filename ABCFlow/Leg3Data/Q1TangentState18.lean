/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-223443 : ℚ) / 576460752303423488, (446899 : ℚ) / 1152921504606846976⟩, ⟨(-175099 : ℚ) / 576460752303423488, (350197 : ℚ) / 1152921504606846976⟩, ⟨(-93463 : ℚ) / 1152921504606846976, (11683 : ℚ) / 144115188075855872⟩], ![⟨(-120354539 : ℚ) / 1152921504606846976, (120354545 : ℚ) / 1152921504606846976⟩, ⟨(-94354449 : ℚ) / 1152921504606846976, (23588613 : ℚ) / 288230376151711744⟩, ⟨(-12362919 : ℚ) / 576460752303423488, (12362919 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state18, box18⟩

end ABCFlow.Leg3Tangent.Q1
