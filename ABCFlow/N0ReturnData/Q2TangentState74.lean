/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-32098414271 : ℚ) / 1152921504606846976, (32098413469 : ℚ) / 1152921504606846976⟩, ⟨(-36388619733 : ℚ) / 1152921504606846976, (9097154931 : ℚ) / 288230376151711744⟩, ⟨(-15389647717 : ℚ) / 576460752303423488, (15389647717 : ℚ) / 576460752303423488⟩], ![⟨(-292728003323 : ℚ) / 1152921504606846976, (292728003617 : ℚ) / 1152921504606846976⟩, ⟨(-17763047031 : ℚ) / 72057594037927936, (71052188125 : ℚ) / 288230376151711744⟩, ⟨(-7467410753 : ℚ) / 36028797018963968, (59739286025 : ℚ) / 288230376151711744⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state74, box74⟩

end ABCFlow.N0ReturnTangent.Q2
