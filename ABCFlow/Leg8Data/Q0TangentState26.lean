/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2209165 : ℚ) / 1152921504606846976, (2209161 : ℚ) / 1152921504606846976⟩, ⟨(-856377 : ℚ) / 576460752303423488, (428187 : ℚ) / 288230376151711744⟩, ⟨(-171081 : ℚ) / 576460752303423488, (171081 : ℚ) / 576460752303423488⟩], ![⟨(-454890503 : ℚ) / 1152921504606846976, (454890525 : ℚ) / 1152921504606846976⟩, ⟨(-43711353 : ℚ) / 144115188075855872, (349690841 : ℚ) / 1152921504606846976⟩, ⟨(-60591379 : ℚ) / 1152921504606846976, (15147845 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state26, box26⟩

end ABCFlow.Leg8Tangent.Q0
