/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-54198481311 : ℚ) / 1152921504606846976, (27099240305 : ℚ) / 576460752303423488⟩, ⟨(-30153832343 : ℚ) / 1152921504606846976, (30153832329 : ℚ) / 1152921504606846976⟩, ⟨(-21666406233 : ℚ) / 576460752303423488, (43332812469 : ℚ) / 1152921504606846976⟩], ![⟨(-131463615773 : ℚ) / 288230376151711744, (525854463165 : ℚ) / 1152921504606846976⟩, ⟨(-271246989543 : ℚ) / 1152921504606846976, (271246989535 : ℚ) / 1152921504606846976⟩, ⟨(-194121529651 : ℚ) / 576460752303423488, (194121529653 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state78, box78⟩

end ABCFlow.Leg3Tangent.Q2
