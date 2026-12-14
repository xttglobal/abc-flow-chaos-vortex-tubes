/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-82895 : ℚ) / 576460752303423488, (5181 : ℚ) / 36028797018963968⟩, ⟨(-65145 : ℚ) / 576460752303423488, (130289 : ℚ) / 1152921504606846976⟩, ⟨(-23633 : ℚ) / 288230376151711744, (47265 : ℚ) / 576460752303423488⟩], ![⟨(-18848889 : ℚ) / 576460752303423488, (37697779 : ℚ) / 1152921504606846976⟩, ⟨(-14857449 : ℚ) / 576460752303423488, (29714901 : ℚ) / 1152921504606846976⟩, ⟨(-10803423 : ℚ) / 576460752303423488, (10803423 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state11, box11⟩

end ABCFlow.Leg7Tangent.Q3
