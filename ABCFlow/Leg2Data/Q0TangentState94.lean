/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-280529419511 : ℚ) / 576460752303423488, (561058837965 : ℚ) / 1152921504606846976⟩, ⟨(-16955397523 : ℚ) / 288230376151711744, (67821590081 : ℚ) / 1152921504606846976⟩, ⟨(-23772923067 : ℚ) / 576460752303423488, (47545846137 : ℚ) / 1152921504606846976⟩], ![⟨(-4893034524995 : ℚ) / 1152921504606846976, (4893034525751 : ℚ) / 1152921504606846976⟩, ⟨(-558749710589 : ℚ) / 1152921504606846976, (558749710571 : ℚ) / 1152921504606846976⟩, ⟨(-24222662627 : ℚ) / 72057594037927936, (96890650511 : ℚ) / 288230376151711744⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state94, box94⟩

end ABCFlow.Leg2Tangent.Q0
