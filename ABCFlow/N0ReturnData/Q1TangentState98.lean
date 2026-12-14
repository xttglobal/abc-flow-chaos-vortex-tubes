/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-729401967873 : ℚ) / 1152921504606846976, (729401969707 : ℚ) / 1152921504606846976⟩, ⟨(-1489910579 : ℚ) / 18014398509481984, (23838569267 : ℚ) / 288230376151711744⟩, ⟨(-33296165569 : ℚ) / 576460752303423488, (66592331131 : ℚ) / 1152921504606846976⟩], ![⟨(-5826077772395 : ℚ) / 1152921504606846976, (2913038887445 : ℚ) / 576460752303423488⟩, ⟨(-43038661223 : ℚ) / 72057594037927936, (688618579559 : ℚ) / 1152921504606846976⟩, ⟨(-232550999305 : ℚ) / 576460752303423488, (465101998617 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state98, box98⟩

end ABCFlow.N0ReturnTangent.Q1
