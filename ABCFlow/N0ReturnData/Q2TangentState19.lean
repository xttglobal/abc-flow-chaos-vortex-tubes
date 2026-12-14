/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-297951 : ℚ) / 576460752303423488, (297949 : ℚ) / 576460752303423488⟩, ⟨(-477781 : ℚ) / 1152921504606846976, (29861 : ℚ) / 72057594037927936⟩, ⟨(-28445 : ℚ) / 288230376151711744, (28445 : ℚ) / 288230376151711744⟩], ![⟨(-138389059 : ℚ) / 1152921504606846976, (69194529 : ℚ) / 576460752303423488⟩, ⟨(-111009363 : ℚ) / 1152921504606846976, (111009365 : ℚ) / 1152921504606846976⟩, ⟨(-6421535 : ℚ) / 288230376151711744, (6421535 : ℚ) / 288230376151711744⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state19, box19⟩

end ABCFlow.N0ReturnTangent.Q2
