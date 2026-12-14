/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-64791 : ℚ) / 288230376151711744, (259167 : ℚ) / 1152921504606846976⟩, ⟨(-182425 : ℚ) / 1152921504606846976, (45607 : ℚ) / 288230376151711744⟩, ⟨(-107839 : ℚ) / 1152921504606846976, (53921 : ℚ) / 576460752303423488⟩], ![⟨(-461607 : ℚ) / 9007199254740992, (29542849 : ℚ) / 576460752303423488⟩, ⟨(-41696299 : ℚ) / 1152921504606846976, (41696303 : ℚ) / 1152921504606846976⟩, ⟨(-24706409 : ℚ) / 1152921504606846976, (24706411 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state13, box13⟩

end ABCFlow.Leg7Tangent.Q2
