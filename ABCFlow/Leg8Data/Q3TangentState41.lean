/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-32145299 : ℚ) / 576460752303423488, (64290627 : ℚ) / 1152921504606846976⟩, ⟨(-16551941 : ℚ) / 1152921504606846976, (16551955 : ℚ) / 1152921504606846976⟩, ⟨(-9703163 : ℚ) / 1152921504606846976, (2425791 : ℚ) / 288230376151711744⟩], ![⟨(-977121457 : ℚ) / 144115188075855872, (7816971703 : ℚ) / 1152921504606846976⟩, ⟨(-308892553 : ℚ) / 288230376151711744, (308892555 : ℚ) / 288230376151711744⟩, ⟨(-426636337 : ℚ) / 1152921504606846976, (426636337 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state41, box41⟩

end ABCFlow.Leg8Tangent.Q3
