/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5410382265 : ℚ) / 1152921504606846976, (2705190027 : ℚ) / 576460752303423488⟩, ⟨(-88195243 : ℚ) / 36028797018963968, (1411123885 : ℚ) / 576460752303423488⟩, ⟨(-3280725849 : ℚ) / 1152921504606846976, (1640362925 : ℚ) / 576460752303423488⟩], ![⟨(-89266675561 : ℚ) / 576460752303423488, (178533351391 : ℚ) / 1152921504606846976⟩, ⟨(-14840791183 : ℚ) / 576460752303423488, (29681582363 : ℚ) / 1152921504606846976⟩, ⟨(-33892930293 : ℚ) / 1152921504606846976, (16946465147 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state61, box61⟩

end ABCFlow.Leg3Tangent.Q2
