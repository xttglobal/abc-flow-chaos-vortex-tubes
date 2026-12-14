/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-248325 : ℚ) / 1152921504606846976, (248331 : ℚ) / 1152921504606846976⟩, ⟨(-173047 : ℚ) / 1152921504606846976, (173039 : ℚ) / 1152921504606846976⟩, ⟨(-43739 : ℚ) / 576460752303423488, (87477 : ℚ) / 1152921504606846976⟩], ![⟨(-71529127 : ℚ) / 1152921504606846976, (35764565 : ℚ) / 576460752303423488⟩, ⟨(-6246521 : ℚ) / 144115188075855872, (49972169 : ℚ) / 1152921504606846976⟩, ⟨(-25312351 : ℚ) / 1152921504606846976, (25312353 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state14, box14⟩

end ABCFlow.Leg4Tangent.Q3
