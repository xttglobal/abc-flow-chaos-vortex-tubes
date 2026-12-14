/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1701225 : ℚ) / 1152921504606846976, (850615 : ℚ) / 576460752303423488⟩, ⟨(-335875 : ℚ) / 288230376151711744, (1343509 : ℚ) / 1152921504606846976⟩, ⟨(-129847 : ℚ) / 576460752303423488, (259693 : ℚ) / 1152921504606846976⟩], ![⟨(-378075403 : ℚ) / 1152921504606846976, (378075405 : ℚ) / 1152921504606846976⟩, ⟨(-297342191 : ℚ) / 1152921504606846976, (37167775 : ℚ) / 144115188075855872⟩, ⟨(-25599999 : ℚ) / 576460752303423488, (51199999 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state25, box25⟩

end ABCFlow.N0ReturnTangent.Q1
