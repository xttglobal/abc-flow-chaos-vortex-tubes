/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-95695219 : ℚ) / 576460752303423488, (47847555 : ℚ) / 288230376151711744⟩, ⟨(-39783213 : ℚ) / 1152921504606846976, (19891601 : ℚ) / 576460752303423488⟩, ⟨(-3925945 : ℚ) / 144115188075855872, (31407559 : ℚ) / 1152921504606846976⟩], ![⟨(-18356779309 : ℚ) / 1152921504606846976, (18356779239 : ℚ) / 1152921504606846976⟩, ⟨(-1516533159 : ℚ) / 1152921504606846976, (189566643 : ℚ) / 144115188075855872⟩, ⟨(-739628927 : ℚ) / 1152921504606846976, (5778351 : ℚ) / 9007199254740992⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state46, box46⟩

end ABCFlow.Leg8Tangent.Q2
