/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4675627 : ℚ) / 1152921504606846976, (1168907 : ℚ) / 288230376151711744⟩, ⟨(-3182137 : ℚ) / 1152921504606846976, (3182135 : ℚ) / 1152921504606846976⟩, ⟨(-394559 : ℚ) / 576460752303423488, (789117 : ℚ) / 1152921504606846976⟩], ![⟨(-937708237 : ℚ) / 1152921504606846976, (468854121 : ℚ) / 576460752303423488⟩, ⟨(-604903949 : ℚ) / 1152921504606846976, (604903953 : ℚ) / 1152921504606846976⟩, ⟨(-56626333 : ℚ) / 576460752303423488, (14156583 : ℚ) / 144115188075855872⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state30, box30⟩

end ABCFlow.N0ReturnTangent.Q0
