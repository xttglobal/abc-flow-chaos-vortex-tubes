/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-20045919 : ℚ) / 1152921504606846976, (2505731 : ℚ) / 144115188075855872⟩, ⟨(-8734377 : ℚ) / 1152921504606846976, (68237 : ℚ) / 9007199254740992⟩, ⟨(-822293 : ℚ) / 288230376151711744, (3289173 : ℚ) / 1152921504606846976⟩], ![⟨(-801425903 : ℚ) / 288230376151711744, (3205703613 : ℚ) / 1152921504606846976⟩, ⟨(-1164188247 : ℚ) / 1152921504606846976, (582094127 : ℚ) / 576460752303423488⟩, ⟨(-72585669 : ℚ) / 288230376151711744, (290342677 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state36, box36⟩

end ABCFlow.Leg7Tangent.Q0
