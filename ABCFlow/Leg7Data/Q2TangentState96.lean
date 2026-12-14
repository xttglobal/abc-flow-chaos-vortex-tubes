/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-979300899283 : ℚ) / 1152921504606846976, (979300905055 : ℚ) / 1152921504606846976⟩, ⟨(-114114297313 : ℚ) / 1152921504606846976, (57057148657 : ℚ) / 576460752303423488⟩, ⟨(-82750003921 : ℚ) / 1152921504606846976, (82750003923 : ℚ) / 1152921504606846976⟩], ![⟨(-3868881107821 : ℚ) / 576460752303423488, (1934440555443 : ℚ) / 288230376151711744⟩, ⟨(-851644635839 : ℚ) / 1152921504606846976, (851644635819 : ℚ) / 1152921504606846976⟩, ⟨(-608456215489 : ℚ) / 1152921504606846976, (38028513469 : ℚ) / 72057594037927936⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state96, box96⟩

end ABCFlow.Leg7Tangent.Q2
