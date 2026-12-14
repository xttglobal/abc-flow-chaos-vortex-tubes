/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-107924311 : ℚ) / 36028797018963968, (107924295 : ℚ) / 36028797018963968⟩, ⟨(-829785783 : ℚ) / 576460752303423488, (829785781 : ℚ) / 576460752303423488⟩, ⟨(-774848559 : ℚ) / 576460752303423488, (1549697121 : ℚ) / 1152921504606846976⟩], ![⟨(-145391457253 : ℚ) / 1152921504606846976, (2271741547 : ℚ) / 18014398509481984⟩, ⟨(-9357081607 : ℚ) / 576460752303423488, (2339270403 : ℚ) / 144115188075855872⟩, ⟨(-1065863001 : ℚ) / 72057594037927936, (8526904009 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state59, box59⟩

end ABCFlow.Leg3Tangent.Q0
