/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2209127 : ℚ) / 1152921504606846976, (2209131 : ℚ) / 1152921504606846976⟩, ⟨(-214117 : ℚ) / 144115188075855872, (1712935 : ℚ) / 1152921504606846976⟩, ⟨(-342247 : ℚ) / 1152921504606846976, (342247 : ℚ) / 1152921504606846976⟩], ![⟨(-454894965 : ℚ) / 1152921504606846976, (454894973 : ℚ) / 1152921504606846976⟩, ⟨(-349748557 : ℚ) / 1152921504606846976, (349748563 : ℚ) / 1152921504606846976⟩, ⟨(-15156099 : ℚ) / 288230376151711744, (60624395 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state26, box26⟩

end ABCFlow.Leg8Tangent.Q1
