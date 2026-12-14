/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-218790503283 : ℚ) / 1152921504606846976, (109395252333 : ℚ) / 576460752303423488⟩, ⟨(-67468825739 : ℚ) / 1152921504606846976, (33734412863 : ℚ) / 576460752303423488⟩, ⟨(-24579589473 : ℚ) / 576460752303423488, (49159178957 : ℚ) / 1152921504606846976⟩], ![⟨(-962687291773 : ℚ) / 576460752303423488, (962687291737 : ℚ) / 576460752303423488⟩, ⟨(-566076265771 : ℚ) / 1152921504606846976, (283038132891 : ℚ) / 576460752303423488⟩, ⟨(-25751767347 : ℚ) / 72057594037927936, (412028277545 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state86, box86⟩

end ABCFlow.Leg2Tangent.Q2
