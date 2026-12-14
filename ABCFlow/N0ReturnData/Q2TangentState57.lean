/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2583187679 : ℚ) / 1152921504606846976, (645796493 : ℚ) / 288230376151711744⟩, ⟨(-1119244965 : ℚ) / 1152921504606846976, (279811239 : ℚ) / 288230376151711744⟩, ⟨(-469931735 : ℚ) / 576460752303423488, (939863471 : ℚ) / 1152921504606846976⟩], ![⟨(-112940092557 : ℚ) / 1152921504606846976, (112940093179 : ℚ) / 1152921504606846976⟩, ⟨(-2934537375 : ℚ) / 288230376151711744, (11738149503 : ℚ) / 1152921504606846976⟩, ⟨(-9410402553 : ℚ) / 1152921504606846976, (4705201277 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state57, box57⟩

end ABCFlow.N0ReturnTangent.Q2
