/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State135
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box135 : Fin 2 → JetChecker.Box := ![![⟨(-402314399011 : ℚ) / 1152921504606846976, (201157200743 : ℚ) / 576460752303423488⟩, ⟨(-149025930727 : ℚ) / 1152921504606846976, (37256482757 : ℚ) / 288230376151711744⟩, ⟨(-108770585201 : ℚ) / 1152921504606846976, (54385292599 : ℚ) / 576460752303423488⟩], ![⟨(-5334521111773 : ℚ) / 1152921504606846976, (2667260556629 : ℚ) / 576460752303423488⟩, ⟨(-585348621169 : ℚ) / 576460752303423488, (1170697242503 : ℚ) / 1152921504606846976⟩, ⟨(-684305472365 : ℚ) / 1152921504606846976, (684305472365 : ℚ) / 1152921504606846976⟩]]

def state135 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state135, box135⟩

end ABCFlow.Leg6Tangent.Q2
