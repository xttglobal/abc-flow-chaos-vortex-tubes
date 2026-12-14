/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-908793567 : ℚ) / 288230376151711744, (3635174419 : ℚ) / 1152921504606846976⟩, ⟨(-1712808277 : ℚ) / 1152921504606846976, (1712808275 : ℚ) / 1152921504606846976⟩, ⟨(-1482005317 : ℚ) / 1152921504606846976, (1482005319 : ℚ) / 1152921504606846976⟩], ![⟨(-66107191129 : ℚ) / 576460752303423488, (132214383287 : ℚ) / 1152921504606846976⟩, ⟨(-252843727 : ℚ) / 18014398509481984, (16181998531 : ℚ) / 1152921504606846976⟩, ⟨(-13568458807 : ℚ) / 1152921504606846976, (13568458807 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state58, box58⟩

end ABCFlow.Leg8Tangent.Q1
