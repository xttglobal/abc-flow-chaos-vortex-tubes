/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-216731738895 : ℚ) / 576460752303423488, (433463477921 : ℚ) / 1152921504606846976⟩, ⟨(-280968968897 : ℚ) / 1152921504606846976, (280968968889 : ℚ) / 1152921504606846976⟩, ⟨(-1269851815 : ℚ) / 9007199254740992, (162541032323 : ℚ) / 1152921504606846976⟩], ![⟨(-3544036458947 : ℚ) / 1152921504606846976, (221502278703 : ℚ) / 72057594037927936⟩, ⟨(-983816462669 : ℚ) / 576460752303423488, (1967632925359 : ℚ) / 1152921504606846976⟩, ⟨(-1074380148351 : ℚ) / 1152921504606846976, (537190074171 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state108, box108⟩

end ABCFlow.Leg4Tangent.Q2
