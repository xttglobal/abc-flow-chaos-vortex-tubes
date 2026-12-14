/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-372442318683 : ℚ) / 1152921504606846976, (372442320875 : ℚ) / 1152921504606846976⟩, ⟨(-68177878207 : ℚ) / 1152921504606846976, (68177878195 : ℚ) / 1152921504606846976⟩, ⟨(-10110249625 : ℚ) / 288230376151711744, (10110249627 : ℚ) / 288230376151711744⟩], ![⟨(-408107604279 : ℚ) / 144115188075855872, (1632430417057 : ℚ) / 576460752303423488⟩, ⟨(-285191093043 : ℚ) / 576460752303423488, (35648886631 : ℚ) / 72057594037927936⟩, ⟨(-42161225717 : ℚ) / 144115188075855872, (337289805731 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state90, box90⟩

end ABCFlow.Leg2Tangent.Q2
