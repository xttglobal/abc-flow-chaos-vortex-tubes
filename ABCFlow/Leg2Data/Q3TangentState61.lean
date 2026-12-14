/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-2989064481 : ℚ) / 576460752303423488, (5978128949 : ℚ) / 1152921504606846976⟩, ⟨(-3153965771 : ℚ) / 1152921504606846976, (3153965771 : ℚ) / 1152921504606846976⟩, ⟨(-3705707487 : ℚ) / 1152921504606846976, (115803359 : ℚ) / 36028797018963968⟩], ![⟨(-89631559531 : ℚ) / 576460752303423488, (44815779379 : ℚ) / 288230376151711744⟩, ⟨(-15489720223 : ℚ) / 576460752303423488, (30979440443 : ℚ) / 1152921504606846976⟩, ⟨(-35757785367 : ℚ) / 1152921504606846976, (35757785367 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state61, box61⟩

end ABCFlow.Leg2Tangent.Q3
