/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-1932069 : ℚ) / 144115188075855872, (15456497 : ℚ) / 1152921504606846976⟩, ⟨(-6638269 : ℚ) / 1152921504606846976, (829781 : ℚ) / 144115188075855872⟩, ⟨(-2427765 : ℚ) / 1152921504606846976, (2427763 : ℚ) / 1152921504606846976⟩], ![⟨(-2594002001 : ℚ) / 1152921504606846976, (2594002023 : ℚ) / 1152921504606846976⟩, ⟨(-932343523 : ℚ) / 1152921504606846976, (932343527 : ℚ) / 1152921504606846976⟩, ⟨(-55281435 : ℚ) / 288230376151711744, (55281435 : ℚ) / 288230376151711744⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state35, box35⟩

end ABCFlow.N0ReturnTangent.Q2
