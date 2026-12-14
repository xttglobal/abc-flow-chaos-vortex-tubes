/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-355112717373 : ℚ) / 576460752303423488, (710225436513 : ℚ) / 1152921504606846976⟩, ⟨(-101083708607 : ℚ) / 1152921504606846976, (101083708619 : ℚ) / 1152921504606846976⟩, ⟨(-8510258547 : ℚ) / 144115188075855872, (68082068369 : ℚ) / 1152921504606846976⟩], ![⟨(-44182035709 : ℚ) / 9007199254740992, (5655300573157 : ℚ) / 1152921504606846976⟩, ⟨(-359053927783 : ℚ) / 576460752303423488, (718107855557 : ℚ) / 1152921504606846976⟩, ⟨(-231752083141 : ℚ) / 576460752303423488, (463504166289 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state99, box99⟩

end ABCFlow.N0ReturnTangent.Q1
