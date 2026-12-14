/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-27455 : ℚ) / 144115188075855872, (219641 : ℚ) / 1152921504606846976⟩, ⟨(-81449 : ℚ) / 576460752303423488, (162897 : ℚ) / 1152921504606846976⟩, ⟨(-13575 : ℚ) / 144115188075855872, (54299 : ℚ) / 576460752303423488⟩], ![⟨(-12094119 : ℚ) / 288230376151711744, (1511765 : ℚ) / 36028797018963968⟩, ⟨(-36002081 : ℚ) / 1152921504606846976, (18001041 : ℚ) / 576460752303423488⟩, ⟨(-12035755 : ℚ) / 576460752303423488, (6017879 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state12, box12⟩

end ABCFlow.Leg8Tangent.Q0
