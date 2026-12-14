/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-390042556007 : ℚ) / 1152921504606846976, (195021278065 : ℚ) / 576460752303423488⟩, ⟨(-350032780657 : ℚ) / 1152921504606846976, (350032780651 : ℚ) / 1152921504606846976⟩, ⟨(-300373152033 : ℚ) / 1152921504606846976, (37546644005 : ℚ) / 144115188075855872⟩], ![⟨(-683916162299 : ℚ) / 288230376151711744, (2735664650005 : ℚ) / 1152921504606846976⟩, ⟨(-2161137414481 : ℚ) / 1152921504606846976, (2161137414453 : ℚ) / 1152921504606846976⟩, ⟨(-1762187726165 : ℚ) / 1152921504606846976, (440546931545 : ℚ) / 288230376151711744⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state109, box109⟩

end ABCFlow.Leg8Tangent.Q1
