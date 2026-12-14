/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-33323355 : ℚ) / 1152921504606846976, (33323255 : ℚ) / 1152921504606846976⟩, ⟨(-2458907 : ℚ) / 288230376151711744, (9835605 : ℚ) / 1152921504606846976⟩, ⟨(-2486441 : ℚ) / 576460752303423488, (1243221 : ℚ) / 288230376151711744⟩], ![⟨(-5450962611 : ℚ) / 1152921504606846976, (5450962625 : ℚ) / 1152921504606846976⟩, ⟨(-1117851463 : ℚ) / 1152921504606846976, (1117851455 : ℚ) / 1152921504606846976⟩, ⟨(-337032731 : ℚ) / 1152921504606846976, (337032733 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state39, box39⟩

end ABCFlow.Leg3Tangent.Q2
