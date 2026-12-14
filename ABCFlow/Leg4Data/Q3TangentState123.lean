/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2976875434205 : ℚ) / 1152921504606846976, (2976875432213 : ℚ) / 1152921504606846976⟩, ⟨(-1017273114687 : ℚ) / 1152921504606846976, (254318278673 : ℚ) / 288230376151711744⟩, ⟨(-176390194309 : ℚ) / 576460752303423488, (352780388619 : ℚ) / 1152921504606846976⟩], ![⟨(-20357086549771 : ℚ) / 1152921504606846976, (20357086551039 : ℚ) / 1152921504606846976⟩, ⟨(-850537873289 : ℚ) / 144115188075855872, (3402151493155 : ℚ) / 576460752303423488⟩, ⟨(-2320421538733 : ℚ) / 1152921504606846976, (290052692341 : ℚ) / 144115188075855872⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state123, box123⟩

end ABCFlow.Leg4Tangent.Q3
