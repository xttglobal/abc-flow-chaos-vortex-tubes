/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-24915 : ℚ) / 576460752303423488, (49833 : ℚ) / 1152921504606846976⟩, ⟨(-46751 : ℚ) / 1152921504606846976, (46749 : ℚ) / 1152921504606846976⟩, ⟨(-20529 : ℚ) / 576460752303423488, (20529 : ℚ) / 576460752303423488⟩], ![⟨(-6629349 : ℚ) / 576460752303423488, (3314675 : ℚ) / 288230376151711744⟩, ⟨(-12508999 : ℚ) / 1152921504606846976, (1563625 : ℚ) / 144115188075855872⟩, ⟨(-5501915 : ℚ) / 576460752303423488, (11003831 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state7, box7⟩

end ABCFlow.Leg3Tangent.Q1
