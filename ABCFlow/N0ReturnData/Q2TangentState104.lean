/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-485563115437 : ℚ) / 1152921504606846976, (485563112871 : ℚ) / 1152921504606846976⟩, ⟨(-58549092623 : ℚ) / 288230376151711744, (234196370499 : ℚ) / 1152921504606846976⟩, ⟨(-52505236883 : ℚ) / 576460752303423488, (26252618441 : ℚ) / 288230376151711744⟩], ![⟨(-3798441930267 : ℚ) / 1152921504606846976, (3798441931227 : ℚ) / 1152921504606846976⟩, ⟨(-24682001149 : ℚ) / 18014398509481984, (1579648073533 : ℚ) / 1152921504606846976⟩, ⟨(-668278198405 : ℚ) / 1152921504606846976, (167069549601 : ℚ) / 288230376151711744⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state104, box104⟩

end ABCFlow.N0ReturnTangent.Q2
