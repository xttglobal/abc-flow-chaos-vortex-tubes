/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-327226041503 : ℚ) / 1152921504606846976, (163613021013 : ℚ) / 576460752303423488⟩, ⟨(-19544808851 : ℚ) / 288230376151711744, (78179235411 : ℚ) / 1152921504606846976⟩, ⟨(-24540021231 : ℚ) / 576460752303423488, (24540021231 : ℚ) / 576460752303423488⟩], ![⟨(-2652202612199 : ℚ) / 1152921504606846976, (2652202610551 : ℚ) / 1152921504606846976⟩, ⟨(-606118451643 : ℚ) / 1152921504606846976, (606118451635 : ℚ) / 1152921504606846976⟩, ⟨(-380001697723 : ℚ) / 1152921504606846976, (380001697723 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state88, box88⟩

end ABCFlow.N0ReturnTangent.Q3
