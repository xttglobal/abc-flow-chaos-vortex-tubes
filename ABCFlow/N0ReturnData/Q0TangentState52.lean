/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-89016935 : ℚ) / 144115188075855872, (44508465 : ℚ) / 72057594037927936⟩, ⟨(-94641491 : ℚ) / 576460752303423488, (47320745 : ℚ) / 288230376151711744⟩, ⟨(-5151903 : ℚ) / 36028797018963968, (164860895 : ℚ) / 1152921504606846976⟩], ![⟨(-50278088939 : ℚ) / 1152921504606846976, (50278089137 : ℚ) / 1152921504606846976⟩, ⟨(-3062024865 : ℚ) / 1152921504606846976, (1531012435 : ℚ) / 576460752303423488⟩, ⟨(-2142108319 : ℚ) / 1152921504606846976, (2142108319 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state52, box52⟩

end ABCFlow.N0ReturnTangent.Q0
