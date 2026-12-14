/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-708181 : ℚ) / 1152921504606846976, (354089 : ℚ) / 576460752303423488⟩, ⟨(-143737 : ℚ) / 288230376151711744, (143735 : ℚ) / 288230376151711744⟩, ⟨(-59111 : ℚ) / 576460752303423488, (59111 : ℚ) / 576460752303423488⟩], ![⟨(-93874715 : ℚ) / 576460752303423488, (93874719 : ℚ) / 576460752303423488⟩, ⟨(-19074575 : ℚ) / 144115188075855872, (152596597 : ℚ) / 1152921504606846976⟩, ⟨(-14845725 : ℚ) / 576460752303423488, (14845725 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state21, box21⟩

end ABCFlow.Leg3Tangent.Q2
