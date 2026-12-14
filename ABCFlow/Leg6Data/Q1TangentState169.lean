/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State169
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box169 : Fin 2 → JetChecker.Box := ![![⟨(-915404942025 : ℚ) / 576460752303423488, (57212808985 : ℚ) / 36028797018963968⟩, ⟨(-1161654028281 : ℚ) / 1152921504606846976, (290413507093 : ℚ) / 288230376151711744⟩, ⟨(-759555688899 : ℚ) / 1152921504606846976, (379777844455 : ℚ) / 576460752303423488⟩], ![⟨(-17140477693041 : ℚ) / 1152921504606846976, (8570238844725 : ℚ) / 576460752303423488⟩, ⟨(-6171111869603 : ℚ) / 1152921504606846976, (3085555934775 : ℚ) / 576460752303423488⟩, ⟨(-3741162837909 : ℚ) / 1152921504606846976, (1870581418949 : ℚ) / 576460752303423488⟩]]

def state169 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state169, box169⟩

end ABCFlow.Leg6Tangent.Q1
