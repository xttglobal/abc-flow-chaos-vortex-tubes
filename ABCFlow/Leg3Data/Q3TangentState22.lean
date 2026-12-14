/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-26295 : ℚ) / 36028797018963968, (841439 : ℚ) / 1152921504606846976⟩, ⟨(-341009 : ℚ) / 576460752303423488, (85253 : ℚ) / 144115188075855872⟩, ⟨(-16785 : ℚ) / 144115188075855872, (134281 : ℚ) / 1152921504606846976⟩], ![⟨(-221609793 : ℚ) / 1152921504606846976, (110804897 : ℚ) / 576460752303423488⟩, ⟨(-179808903 : ℚ) / 1152921504606846976, (89904445 : ℚ) / 576460752303423488⟩, ⟨(-33063907 : ℚ) / 1152921504606846976, (1033247 : ℚ) / 36028797018963968⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state22, box22⟩

end ABCFlow.Leg3Tangent.Q3
