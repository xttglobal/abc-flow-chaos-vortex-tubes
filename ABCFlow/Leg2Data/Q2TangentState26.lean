/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-964741 : ℚ) / 576460752303423488, (964747 : ℚ) / 576460752303423488⟩, ⟨(-373451 : ℚ) / 288230376151711744, (746907 : ℚ) / 576460752303423488⟩, ⟨(-297815 : ℚ) / 1152921504606846976, (37227 : ℚ) / 144115188075855872⟩], ![⟨(-454331541 : ℚ) / 1152921504606846976, (454331541 : ℚ) / 1152921504606846976⟩, ⟨(-348677273 : ℚ) / 1152921504606846976, (348677271 : ℚ) / 1152921504606846976⟩, ⟨(-60172265 : ℚ) / 1152921504606846976, (7521533 : ℚ) / 144115188075855872⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state26, box26⟩

end ABCFlow.Leg2Tangent.Q2
