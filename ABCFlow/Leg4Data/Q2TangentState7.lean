/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-46703 : ℚ) / 1152921504606846976, (46701 : ℚ) / 1152921504606846976⟩, ⟨(-10957 : ℚ) / 288230376151711744, (43825 : ℚ) / 1152921504606846976⟩, ⟨(-19251 : ℚ) / 576460752303423488, (19251 : ℚ) / 576460752303423488⟩], ![⟨(-3300603 : ℚ) / 288230376151711744, (6601207 : ℚ) / 576460752303423488⟩, ⟨(-6229189 : ℚ) / 576460752303423488, (12458379 : ℚ) / 1152921504606846976⟩, ⟨(-10962381 : ℚ) / 1152921504606846976, (10962381 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state7, box7⟩

end ABCFlow.Leg4Tangent.Q2
