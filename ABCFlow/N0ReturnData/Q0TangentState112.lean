/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-24198580175 : ℚ) / 72057594037927936, (387177282743 : ℚ) / 1152921504606846976⟩, ⟨(-484539848525 : ℚ) / 1152921504606846976, (484539848521 : ℚ) / 1152921504606846976⟩, ⟨(-24638785101 : ℚ) / 72057594037927936, (197110280799 : ℚ) / 576460752303423488⟩], ![⟨(-1380133569499 : ℚ) / 576460752303423488, (1380133569623 : ℚ) / 576460752303423488⟩, ⟨(-3135105799917 : ℚ) / 1152921504606846976, (3135105799925 : ℚ) / 1152921504606846976⟩, ⟨(-2471735420343 : ℚ) / 1152921504606846976, (2471735420359 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state112, box112⟩

end ABCFlow.N0ReturnTangent.Q0
