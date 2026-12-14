/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5892705357 : ℚ) / 1152921504606846976, (5892705807 : ℚ) / 1152921504606846976⟩, ⟨(-3082925045 : ℚ) / 1152921504606846976, (770731263 : ℚ) / 288230376151711744⟩, ⟨(-99715285 : ℚ) / 36028797018963968, (99715285 : ℚ) / 36028797018963968⟩], ![⟨(-169332594139 : ℚ) / 1152921504606846976, (169332594845 : ℚ) / 1152921504606846976⟩, ⟨(-425009981 : ℚ) / 18014398509481984, (13600319395 : ℚ) / 576460752303423488⟩, ⟨(-6910937527 : ℚ) / 288230376151711744, (27643750109 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state60, box60⟩

end ABCFlow.Leg8Tangent.Q3
