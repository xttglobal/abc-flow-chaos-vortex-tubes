/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-733903455045 : ℚ) / 1152921504606846976, (183475863751 : ℚ) / 288230376151711744⟩, ⟨(-344683513287 : ℚ) / 576460752303423488, (5385679895 : ℚ) / 9007199254740992⟩, ⟨(-384408372047 : ℚ) / 1152921504606846976, (96102093007 : ℚ) / 288230376151711744⟩], ![⟨(-4931845730693 : ℚ) / 1152921504606846976, (4931845730895 : ℚ) / 1152921504606846976⟩, ⟨(-4407390986061 : ℚ) / 1152921504606846976, (4407390986079 : ℚ) / 1152921504606846976⟩, ⟨(-1204260782667 : ℚ) / 576460752303423488, (1204260782675 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state115, box115⟩

end ABCFlow.N0ReturnTangent.Q0
