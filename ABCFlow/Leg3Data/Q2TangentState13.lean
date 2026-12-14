/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-220351 : ℚ) / 1152921504606846976, (220351 : ℚ) / 1152921504606846976⟩, ⟨(-153 : ℚ) / 1125899906842624, (156671 : ℚ) / 1152921504606846976⟩, ⟨(-92461 : ℚ) / 1152921504606846976, (23115 : ℚ) / 288230376151711744⟩], ![⟨(-59742081 : ℚ) / 1152921504606846976, (14935521 : ℚ) / 288230376151711744⟩, ⟨(-42610049 : ℚ) / 1152921504606846976, (42610045 : ℚ) / 1152921504606846976⟩, ⟨(-25214415 : ℚ) / 1152921504606846976, (25214417 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state13, box13⟩

end ABCFlow.Leg3Tangent.Q2
