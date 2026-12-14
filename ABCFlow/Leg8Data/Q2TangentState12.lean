/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-219657 : ℚ) / 1152921504606846976, (109829 : ℚ) / 576460752303423488⟩, ⟨(-162885 : ℚ) / 1152921504606846976, (40721 : ℚ) / 288230376151711744⟩, ⟨(-13575 : ℚ) / 144115188075855872, (13575 : ℚ) / 144115188075855872⟩], ![⟨(-12093741 : ℚ) / 288230376151711744, (12093743 : ℚ) / 288230376151711744⟩, ⟨(-17997783 : ℚ) / 576460752303423488, (17997781 : ℚ) / 576460752303423488⟩, ⟨(-12034231 : ℚ) / 576460752303423488, (24068465 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state12, box12⟩

end ABCFlow.Leg8Tangent.Q2
