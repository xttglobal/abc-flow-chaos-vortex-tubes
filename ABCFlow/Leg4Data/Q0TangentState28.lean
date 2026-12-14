/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-1263325 : ℚ) / 576460752303423488, (1263321 : ℚ) / 576460752303423488⟩, ⟨(-115823 : ℚ) / 72057594037927936, (1853151 : ℚ) / 1152921504606846976⟩, ⟨(-406145 : ℚ) / 1152921504606846976, (406143 : ℚ) / 1152921504606846976⟩], ![⟨(-326506433 : ℚ) / 576460752303423488, (653012861 : ℚ) / 1152921504606846976⟩, ⟨(-466920275 : ℚ) / 1152921504606846976, (466920267 : ℚ) / 1152921504606846976⟩, ⟨(-82848087 : ℚ) / 1152921504606846976, (10356011 : ℚ) / 144115188075855872⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state28, box28⟩

end ABCFlow.Leg4Tangent.Q0
