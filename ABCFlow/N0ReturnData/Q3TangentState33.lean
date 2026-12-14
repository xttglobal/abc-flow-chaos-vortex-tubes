/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9480713 : ℚ) / 1152921504606846976, (2370179 : ℚ) / 288230376151711744⟩, ⟨(-2511239 : ℚ) / 576460752303423488, (1255625 : ℚ) / 288230376151711744⟩, ⟨(-779153 : ℚ) / 576460752303423488, (1558307 : ℚ) / 1152921504606846976⟩], ![⟨(-860495749 : ℚ) / 576460752303423488, (1720991467 : ℚ) / 1152921504606846976⟩, ⟨(-405794597 : ℚ) / 576460752303423488, (811589177 : ℚ) / 1152921504606846976⟩, ⟨(-172756735 : ℚ) / 1152921504606846976, (86378367 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state33, box33⟩

end ABCFlow.N0ReturnTangent.Q3
