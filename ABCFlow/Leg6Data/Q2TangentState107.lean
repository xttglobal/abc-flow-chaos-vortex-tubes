/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-97971473077 : ℚ) / 1152921504606846976, (24492868507 : ℚ) / 288230376151711744⟩, ⟨(-8956813463 : ℚ) / 288230376151711744, (17913627149 : ℚ) / 576460752303423488⟩, ⟨(-311038417 : ℚ) / 1152921504606846976, (311038417 : ℚ) / 1152921504606846976⟩], ![⟨(-799839078129 : ℚ) / 576460752303423488, (49989942401 : ℚ) / 36028797018963968⟩, ⟨(-285460474395 : ℚ) / 576460752303423488, (570920949033 : ℚ) / 1152921504606846976⟩, ⟨(-3892036633 : ℚ) / 1152921504606846976, (1946018317 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state107, box107⟩

end ABCFlow.Leg6Tangent.Q2
