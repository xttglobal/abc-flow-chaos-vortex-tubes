/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1661894813 : ℚ) / 576460752303423488, (1661893861 : ℚ) / 576460752303423488⟩, ⟨(-777972517 : ℚ) / 576460752303423488, (777972513 : ℚ) / 576460752303423488⟩, ⟨(-1354515171 : ℚ) / 1152921504606846976, (338628793 : ℚ) / 288230376151711744⟩], ![⟨(-130037719743 : ℚ) / 1152921504606846976, (32509430109 : ℚ) / 288230376151711744⟩, ⟨(-7827674057 : ℚ) / 576460752303423488, (15655348117 : ℚ) / 1152921504606846976⟩, ⟨(-6603113533 : ℚ) / 576460752303423488, (3301556767 : ℚ) / 288230376151711744⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state58, box58⟩

end ABCFlow.N0ReturnTangent.Q2
