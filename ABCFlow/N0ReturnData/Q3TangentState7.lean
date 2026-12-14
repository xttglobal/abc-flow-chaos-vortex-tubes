/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-28835 : ℚ) / 576460752303423488, (28835 : ℚ) / 576460752303423488⟩, ⟨(-13529 : ℚ) / 288230376151711744, (27059 : ℚ) / 576460752303423488⟩, ⟨(-47519 : ℚ) / 1152921504606846976, (47519 : ℚ) / 1152921504606846976⟩], ![⟨(-13285651 : ℚ) / 1152921504606846976, (3321413 : ℚ) / 288230376151711744⟩, ⟨(-12537867 : ℚ) / 1152921504606846976, (6268933 : ℚ) / 576460752303423488⟩, ⟨(-11026477 : ℚ) / 1152921504606846976, (11026477 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state7, box7⟩

end ABCFlow.N0ReturnTangent.Q3
