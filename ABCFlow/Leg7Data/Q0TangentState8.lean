/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-35799 : ℚ) / 576460752303423488, (71599 : ℚ) / 1152921504606846976⟩, ⟨(-71829 : ℚ) / 1152921504606846976, (71825 : ℚ) / 1152921504606846976⟩, ⟨(-51291 : ℚ) / 1152921504606846976, (12823 : ℚ) / 288230376151711744⟩], ![⟨(-126215 : ℚ) / 9007199254740992, (16155517 : ℚ) / 1152921504606846976⟩, ⟨(-8138709 : ℚ) / 576460752303423488, (16277419 : ℚ) / 1152921504606846976⟩, ⟨(-5821925 : ℚ) / 576460752303423488, (11643851 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state8, box8⟩

end ABCFlow.Leg7Tangent.Q0
