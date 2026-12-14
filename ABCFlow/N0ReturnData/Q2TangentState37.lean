/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-24654673 : ℚ) / 1152921504606846976, (6163649 : ℚ) / 288230376151711744⟩, ⟨(-4354637 : ℚ) / 576460752303423488, (4354627 : ℚ) / 576460752303423488⟩, ⟨(-3759813 : ℚ) / 1152921504606846976, (1879905 : ℚ) / 576460752303423488⟩], ![⟨(-951151055 : ℚ) / 288230376151711744, (1902302125 : ℚ) / 576460752303423488⟩, ⟨(-518317157 : ℚ) / 576460752303423488, (1036634317 : ℚ) / 1152921504606846976⟩, ⟨(-276957135 : ℚ) / 1152921504606846976, (276957135 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state37, box37⟩

end ABCFlow.N0ReturnTangent.Q2
