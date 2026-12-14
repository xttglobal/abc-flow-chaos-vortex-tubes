/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3295491 : ℚ) / 1152921504606846976, (411937 : ℚ) / 144115188075855872⟩, ⟨(-2337303 : ℚ) / 1152921504606846976, (2337313 : ℚ) / 1152921504606846976⟩, ⟨(-542739 : ℚ) / 1152921504606846976, (135685 : ℚ) / 288230376151711744⟩], ![⟨(-392122641 : ℚ) / 576460752303423488, (392122635 : ℚ) / 576460752303423488⟩, ⟨(-267692371 : ℚ) / 576460752303423488, (535384715 : ℚ) / 1152921504606846976⟩, ⟨(-97255575 : ℚ) / 1152921504606846976, (48627787 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state29, box29⟩

end ABCFlow.Leg3Tangent.Q3
