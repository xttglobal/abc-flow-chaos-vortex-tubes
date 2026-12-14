/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-95859 : ℚ) / 576460752303423488, (95859 : ℚ) / 576460752303423488⟩, ⟨(-142301 : ℚ) / 1152921504606846976, (35575 : ℚ) / 288230376151711744⟩, ⟨(-47415 : ℚ) / 576460752303423488, (94829 : ℚ) / 1152921504606846976⟩], ![⟨(-1510511 : ℚ) / 36028797018963968, (12084087 : ℚ) / 288230376151711744⟩, ⟨(-36003305 : ℚ) / 1152921504606846976, (18001651 : ℚ) / 576460752303423488⟩, ⟨(-24064137 : ℚ) / 1152921504606846976, (24064137 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state12, box12⟩

end ABCFlow.Leg2Tangent.Q1
