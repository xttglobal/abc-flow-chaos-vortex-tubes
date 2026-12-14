/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-139881 : ℚ) / 1125899906842624, (143238211 : ℚ) / 1152921504606846976⟩, ⟨(-116343 : ℚ) / 4503599627370496, (14891911 : ℚ) / 576460752303423488⟩, ⟨(-11339719 : ℚ) / 576460752303423488, (5669859 : ℚ) / 288230376151711744⟩], ![⟨(-15390777711 : ℚ) / 1152921504606846976, (7695388745 : ℚ) / 576460752303423488⟩, ⟨(-695001781 : ℚ) / 576460752303423488, (695001775 : ℚ) / 576460752303423488⟩, ⟨(-636907517 : ℚ) / 1152921504606846976, (636907519 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state45, box45⟩

end ABCFlow.N0ReturnTangent.Q3
