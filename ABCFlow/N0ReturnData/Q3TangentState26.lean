/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-64883 : ℚ) / 36028797018963968, (2076247 : ℚ) / 1152921504606846976⟩, ⟨(-50243 : ℚ) / 36028797018963968, (803895 : ℚ) / 576460752303423488⟩, ⟨(-320623 : ℚ) / 1152921504606846976, (320621 : ℚ) / 1152921504606846976⟩], ![⟨(-454798687 : ℚ) / 1152921504606846976, (454798677 : ℚ) / 1152921504606846976⟩, ⟨(-349123047 : ℚ) / 1152921504606846976, (349123037 : ℚ) / 1152921504606846976⟩, ⟨(-15067633 : ℚ) / 288230376151711744, (15067633 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state26, box26⟩

end ABCFlow.N0ReturnTangent.Q3
