/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-42945 : ℚ) / 1152921504606846976, (21473 : ℚ) / 576460752303423488⟩, ⟨(-8427 : ℚ) / 288230376151711744, (16855 : ℚ) / 576460752303423488⟩, ⟨(-36299 : ℚ) / 1152921504606846976, (36299 : ℚ) / 1152921504606846976⟩], ![⟨(-5676481 : ℚ) / 576460752303423488, (5676481 : ℚ) / 576460752303423488⟩, ⟨(-8962435 : ℚ) / 1152921504606846976, (8962433 : ℚ) / 1152921504606846976⟩, ⟨(-2415703 : ℚ) / 288230376151711744, (9662811 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state6, box6⟩

end ABCFlow.Leg3Tangent.Q3
