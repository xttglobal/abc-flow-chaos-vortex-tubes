/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-178685111449 : ℚ) / 144115188075855872, (1429480890093 : ℚ) / 1152921504606846976⟩, ⟨(-951208073945 : ℚ) / 1152921504606846976, (951208073949 : ℚ) / 1152921504606846976⟩, ⟨(-194207596643 : ℚ) / 576460752303423488, (194207596643 : ℚ) / 576460752303423488⟩], ![⟨(-2474567953057 : ℚ) / 288230376151711744, (9898271813185 : ℚ) / 1152921504606846976⟩, ⟨(-3113702613 : ℚ) / 562949953421312, (6376862951423 : ℚ) / 1152921504606846976⟩, ⟨(-79909966959 : ℚ) / 36028797018963968, (1278559471341 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state119, box119⟩

end ABCFlow.Leg4Tangent.Q3
