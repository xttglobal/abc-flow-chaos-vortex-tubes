/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-595871 : ℚ) / 1152921504606846976, (18621 : ℚ) / 36028797018963968⟩, ⟨(-119453 : ℚ) / 288230376151711744, (477817 : ℚ) / 1152921504606846976⟩, ⟨(-56889 : ℚ) / 576460752303423488, (28445 : ℚ) / 288230376151711744⟩], ![⟨(-138388453 : ℚ) / 1152921504606846976, (69194227 : ℚ) / 576460752303423488⟩, ⟨(-111022173 : ℚ) / 1152921504606846976, (111022175 : ℚ) / 1152921504606846976⟩, ⟨(-25685693 : ℚ) / 1152921504606846976, (25685693 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state19, box19⟩

end ABCFlow.N0ReturnTangent.Q1
