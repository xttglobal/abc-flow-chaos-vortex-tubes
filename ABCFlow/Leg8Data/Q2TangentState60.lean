/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1470695697 : ℚ) / 288230376151711744, (1470695325 : ℚ) / 288230376151711744⟩, ⟨(-769176375 : ℚ) / 288230376151711744, (3076705493 : ℚ) / 1152921504606846976⟩, ⟨(-3187194667 : ℚ) / 1152921504606846976, (398399333 : ℚ) / 144115188075855872⟩], ![⟨(-169035976037 : ℚ) / 1152921504606846976, (169035975557 : ℚ) / 1152921504606846976⟩, ⟨(-27114063911 : ℚ) / 1152921504606846976, (847314497 : ℚ) / 36028797018963968⟩, ⟨(-27578554677 : ℚ) / 1152921504606846976, (13789277339 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state60, box60⟩

end ABCFlow.Leg8Tangent.Q2
