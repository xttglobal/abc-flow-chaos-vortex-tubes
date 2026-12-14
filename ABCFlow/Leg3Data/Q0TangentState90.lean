/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-332513469305 : ℚ) / 1152921504606846976, (83128367173 : ℚ) / 288230376151711744⟩, ⟨(-61835481147 : ℚ) / 1152921504606846976, (30917740565 : ℚ) / 576460752303423488⟩, ⟨(-18393569117 : ℚ) / 576460752303423488, (18393569123 : ℚ) / 576460752303423488⟩], ![⟨(-12142457579 : ℚ) / 4503599627370496, (3108469142433 : ℚ) / 1152921504606846976⟩, ⟨(-68822856425 : ℚ) / 144115188075855872, (275291425701 : ℚ) / 576460752303423488⟩, ⟨(-81639983093 : ℚ) / 288230376151711744, (326559932371 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state90, box90⟩

end ABCFlow.Leg3Tangent.Q0
