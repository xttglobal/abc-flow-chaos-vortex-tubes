/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-25795505655 : ℚ) / 1152921504606846976, (25795505611 : ℚ) / 1152921504606846976⟩, ⟨(-268604571 : ℚ) / 9007199254740992, (34381385085 : ℚ) / 1152921504606846976⟩, ⟨(-6566088761 : ℚ) / 288230376151711744, (26264355041 : ℚ) / 1152921504606846976⟩], ![⟨(-123206375571 : ℚ) / 576460752303423488, (246412751343 : ℚ) / 1152921504606846976⟩, ⟨(-268059031243 : ℚ) / 1152921504606846976, (67014757811 : ℚ) / 288230376151711744⟩, ⟨(-203483871561 : ℚ) / 1152921504606846976, (203483871563 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state73, box73⟩

end ABCFlow.N0ReturnTangent.Q0
