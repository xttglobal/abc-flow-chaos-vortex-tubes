/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-76224786039 : ℚ) / 1152921504606846976, (76224786083 : ℚ) / 1152921504606846976⟩, ⟨(-18915364409 : ℚ) / 576460752303423488, (2364420551 : ℚ) / 72057594037927936⟩, ⟨(-29817684361 : ℚ) / 576460752303423488, (59635368725 : ℚ) / 1152921504606846976⟩], ![⟨(-671229745055 : ℚ) / 1152921504606846976, (671229745163 : ℚ) / 1152921504606846976⟩, ⟨(-77561390213 : ℚ) / 288230376151711744, (310245560857 : ℚ) / 1152921504606846976⟩, ⟨(-121846972319 : ℚ) / 288230376151711744, (487387889269 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state80, box80⟩

end ABCFlow.Leg4Tangent.Q2
