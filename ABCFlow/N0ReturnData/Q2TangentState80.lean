/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-93025358553 : ℚ) / 1152921504606846976, (46512678881 : ℚ) / 576460752303423488⟩, ⟨(-20763278565 : ℚ) / 576460752303423488, (41526557125 : ℚ) / 1152921504606846976⟩, ⟨(-16022229385 : ℚ) / 288230376151711744, (64088917539 : ℚ) / 1152921504606846976⟩], ![⟨(-765151776487 : ℚ) / 1152921504606846976, (191287944195 : ℚ) / 288230376151711744⟩, ⟨(-161374096663 : ℚ) / 576460752303423488, (161374096663 : ℚ) / 576460752303423488⟩, ⟨(-496915799411 : ℚ) / 1152921504606846976, (248457899709 : ℚ) / 576460752303423488⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state80, box80⟩

end ABCFlow.N0ReturnTangent.Q2
