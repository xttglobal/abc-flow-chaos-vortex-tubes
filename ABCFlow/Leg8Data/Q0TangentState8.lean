/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-18853 : ℚ) / 288230376151711744, (18853 : ℚ) / 288230376151711744⟩, ⟨(-18811 : ℚ) / 288230376151711744, (75243 : ℚ) / 1152921504606846976⟩, ⟨(-423 : ℚ) / 9007199254740992, (423 : ℚ) / 9007199254740992⟩], ![⟨(-8204941 : ℚ) / 576460752303423488, (16409883 : ℚ) / 1152921504606846976⟩, ⟨(-16459511 : ℚ) / 1152921504606846976, (16459511 : ℚ) / 1152921504606846976⟩, ⟨(-5933651 : ℚ) / 576460752303423488, (1483413 : ℚ) / 144115188075855872⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state8, box8⟩

end ABCFlow.Leg8Tangent.Q0
