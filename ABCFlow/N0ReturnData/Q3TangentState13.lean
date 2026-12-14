/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-255057 : ℚ) / 1152921504606846976, (127525 : ℚ) / 576460752303423488⟩, ⟨(-181331 : ℚ) / 1152921504606846976, (181335 : ℚ) / 1152921504606846976⟩, ⟨(-53515 : ℚ) / 576460752303423488, (26757 : ℚ) / 288230376151711744⟩], ![⟨(-3742221 : ℚ) / 72057594037927936, (3742221 : ℚ) / 72057594037927936⟩, ⟨(-42701981 : ℚ) / 1152921504606846976, (21350989 : ℚ) / 576460752303423488⟩, ⟨(-25272773 : ℚ) / 1152921504606846976, (6318193 : ℚ) / 288230376151711744⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state13, box13⟩

end ABCFlow.N0ReturnTangent.Q3
