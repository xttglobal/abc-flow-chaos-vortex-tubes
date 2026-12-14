/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-19569969 : ℚ) / 1152921504606846976, (9784991 : ℚ) / 576460752303423488⟩, ⟨(-1903391 : ℚ) / 288230376151711744, (3806793 : ℚ) / 576460752303423488⟩, ⟨(-3024731 : ℚ) / 1152921504606846976, (3024731 : ℚ) / 1152921504606846976⟩], ![⟨(-3151338245 : ℚ) / 1152921504606846976, (3151338193 : ℚ) / 1152921504606846976⟩, ⟨(-7718449 : ℚ) / 9007199254740992, (493980727 : ℚ) / 576460752303423488⟩, ⟨(-62103237 : ℚ) / 288230376151711744, (62103237 : ℚ) / 288230376151711744⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state36, box36⟩

end ABCFlow.N0ReturnTangent.Q3
