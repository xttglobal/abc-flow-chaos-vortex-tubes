/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-45145796793 : ℚ) / 576460752303423488, (90291593647 : ℚ) / 1152921504606846976⟩, ⟨(-44050855277 : ℚ) / 1152921504606846976, (2753178455 : ℚ) / 72057594037927936⟩, ⟨(-67796111475 : ℚ) / 1152921504606846976, (67796111475 : ℚ) / 1152921504606846976⟩], ![⟨(-695200035993 : ℚ) / 1152921504606846976, (347600018203 : ℚ) / 576460752303423488⟩, ⟨(-319405300139 : ℚ) / 1152921504606846976, (79851325033 : ℚ) / 288230376151711744⟩, ⟨(-15315103105 : ℚ) / 36028797018963968, (490083299377 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state79, box79⟩

end ABCFlow.Leg8Tangent.Q1
