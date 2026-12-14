/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-291313799081 : ℚ) / 576460752303423488, (145656899491 : ℚ) / 288230376151711744⟩, ⟨(-78270325217 : ℚ) / 1152921504606846976, (78270325223 : ℚ) / 1152921504606846976⟩, ⟨(-50099950181 : ℚ) / 1152921504606846976, (50099950175 : ℚ) / 1152921504606846976⟩], ![⟨(-1172438329153 : ℚ) / 288230376151711744, (2344876658713 : ℚ) / 576460752303423488⟩, ⟨(-37433370457 : ℚ) / 72057594037927936, (37433370457 : ℚ) / 72057594037927936⟩, ⟨(-190138995051 : ℚ) / 576460752303423488, (380277990103 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state93, box93⟩

end ABCFlow.N0ReturnTangent.Q0
