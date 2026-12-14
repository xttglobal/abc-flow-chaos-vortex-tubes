/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-446921 : ℚ) / 1152921504606846976, (446919 : ℚ) / 1152921504606846976⟩, ⟨(-87541 : ℚ) / 288230376151711744, (175079 : ℚ) / 576460752303423488⟩, ⟨(-23365 : ℚ) / 288230376151711744, (23365 : ℚ) / 288230376151711744⟩], ![⟨(-120356795 : ℚ) / 1152921504606846976, (60178401 : ℚ) / 576460752303423488⟩, ⟨(-94342547 : ℚ) / 1152921504606846976, (94342545 : ℚ) / 1152921504606846976⟩, ⟨(-24724991 : ℚ) / 1152921504606846976, (48291 : ℚ) / 2251799813685248⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state18, box18⟩

end ABCFlow.Leg3Tangent.Q2
