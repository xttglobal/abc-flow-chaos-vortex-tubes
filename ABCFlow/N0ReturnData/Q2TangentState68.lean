/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-13854864327 : ℚ) / 1152921504606846976, (6927431395 : ℚ) / 576460752303423488⟩, ⟨(-8864302219 : ℚ) / 576460752303423488, (17728604431 : ℚ) / 1152921504606846976⟩, ⟨(-16056861109 : ℚ) / 1152921504606846976, (8028430555 : ℚ) / 576460752303423488⟩], ![⟨(-47760895327 : ℚ) / 288230376151711744, (191043581869 : ℚ) / 1152921504606846976⟩, ⟨(-69978931901 : ℚ) / 576460752303423488, (139957863803 : ℚ) / 1152921504606846976⟩, ⟨(-62990235733 : ℚ) / 576460752303423488, (125980471469 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state68, box68⟩

end ABCFlow.N0ReturnTangent.Q2
