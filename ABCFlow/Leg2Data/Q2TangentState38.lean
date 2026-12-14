/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-14353549 : ℚ) / 576460752303423488, (14353589 : ℚ) / 576460752303423488⟩, ⟨(-4622693 : ℚ) / 576460752303423488, (9245399 : ℚ) / 1152921504606846976⟩, ⟨(-135153 : ℚ) / 36028797018963968, (135153 : ℚ) / 36028797018963968⟩], ![⟨(-4563381197 : ℚ) / 1152921504606846976, (4563381193 : ℚ) / 1152921504606846976⟩, ⟨(-1079011683 : ℚ) / 1152921504606846976, (1079011679 : ℚ) / 1152921504606846976⟩, ⟨(-19135417 : ℚ) / 72057594037927936, (306166673 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state38, box38⟩

end ABCFlow.Leg2Tangent.Q2
