/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-148967 : ℚ) / 288230376151711744, (595869 : ℚ) / 1152921504606846976⟩, ⟨(-59733 : ℚ) / 144115188075855872, (238931 : ℚ) / 576460752303423488⟩, ⟨(-113783 : ℚ) / 1152921504606846976, (113783 : ℚ) / 1152921504606846976⟩], ![⟨(-138387839 : ℚ) / 1152921504606846976, (69193921 : ℚ) / 576460752303423488⟩, ⟨(-27758743 : ℚ) / 288230376151711744, (27758743 : ℚ) / 288230376151711744⟩, ⟨(-25685249 : ℚ) / 1152921504606846976, (25685249 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state19, box19⟩

end ABCFlow.N0ReturnTangent.Q0
