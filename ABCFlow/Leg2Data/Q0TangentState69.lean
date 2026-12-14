/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-6478398205 : ℚ) / 576460752303423488, (101224969 : ℚ) / 9007199254740992⟩, ⟨(-4721402313 : ℚ) / 288230376151711744, (4721402311 : ℚ) / 288230376151711744⟩, ⟨(-16097547411 : ℚ) / 1152921504606846976, (8048773707 : ℚ) / 576460752303423488⟩], ![⟨(-181798062221 : ℚ) / 1152921504606846976, (90899031247 : ℚ) / 576460752303423488⟩, ⟨(-80238085777 : ℚ) / 576460752303423488, (80238085773 : ℚ) / 576460752303423488⟩, ⟨(-135884668879 : ℚ) / 1152921504606846976, (135884668883 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state69, box69⟩

end ABCFlow.Leg2Tangent.Q0
