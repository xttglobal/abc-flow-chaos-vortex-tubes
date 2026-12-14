/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-60736638979 : ℚ) / 72057594037927936, (242946555975 : ℚ) / 288230376151711744⟩, ⟨(-729664223741 : ℚ) / 1152921504606846976, (729664223743 : ℚ) / 1152921504606846976⟩, ⟨(-354818393659 : ℚ) / 1152921504606846976, (354818393653 : ℚ) / 1152921504606846976⟩], ![⟨(-202449557163 : ℚ) / 36028797018963968, (6478385828475 : ℚ) / 1152921504606846976⟩, ⟨(-4680115724519 : ℚ) / 1152921504606846976, (2340057862257 : ℚ) / 576460752303423488⟩, ⟨(-2234072320415 : ℚ) / 1152921504606846976, (2234072320413 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state116, box116⟩

end ABCFlow.N0ReturnTangent.Q3
