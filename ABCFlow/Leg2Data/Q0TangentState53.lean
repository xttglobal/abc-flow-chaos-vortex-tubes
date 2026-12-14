/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-837657403 : ℚ) / 1152921504606846976, (418828565 : ℚ) / 576460752303423488⟩, ⟨(-60036283 : ℚ) / 288230376151711744, (60036281 : ℚ) / 288230376151711744⟩, ⟨(-206229487 : ℚ) / 1152921504606846976, (206229489 : ℚ) / 1152921504606846976⟩], ![⟨(-59187236909 : ℚ) / 1152921504606846976, (29593618553 : ℚ) / 576460752303423488⟩, ⟨(-3713687069 : ℚ) / 1152921504606846976, (3713687067 : ℚ) / 1152921504606846976⟩, ⟨(-669600945 : ℚ) / 288230376151711744, (669600945 : ℚ) / 288230376151711744⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state53, box53⟩

end ABCFlow.Leg2Tangent.Q0
