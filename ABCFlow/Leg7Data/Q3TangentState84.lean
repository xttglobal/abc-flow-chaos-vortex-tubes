/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-112627281515 : ℚ) / 576460752303423488, (225254562715 : ℚ) / 1152921504606846976⟩, ⟨(-92257258321 : ℚ) / 1152921504606846976, (92257258323 : ℚ) / 1152921504606846976⟩, ⟨(-93902689669 : ℚ) / 1152921504606846976, (733614763 : ℚ) / 9007199254740992⟩], ![⟨(-1803289691909 : ℚ) / 1152921504606846976, (450822423261 : ℚ) / 288230376151711744⟩, ⟨(-44132470839 : ℚ) / 72057594037927936, (706119533413 : ℚ) / 1152921504606846976⟩, ⟨(-717820234629 : ℚ) / 1152921504606846976, (717820234649 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state84, box84⟩

end ABCFlow.Leg7Tangent.Q3
