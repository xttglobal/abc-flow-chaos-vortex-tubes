/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-11231 : ℚ) / 576460752303423488, (11231 : ℚ) / 576460752303423488⟩, ⟨(-20327 : ℚ) / 1152921504606846976, (20327 : ℚ) / 1152921504606846976⟩, ⟨(-18363 : ℚ) / 1152921504606846976, (9181 : ℚ) / 576460752303423488⟩], ![⟨(-625399 : ℚ) / 144115188075855872, (5003193 : ℚ) / 1152921504606846976⟩, ⟨(-4542719 : ℚ) / 1152921504606846976, (17745 : ℚ) / 4503599627370496⟩, ⟨(-4104845 : ℚ) / 1152921504606846976, (4104845 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state3, box3⟩

end ABCFlow.N0ReturnTangent.Q3
