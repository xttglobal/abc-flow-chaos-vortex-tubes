/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3174949976591 : ℚ) / 1152921504606846976, (3174949976521 : ℚ) / 1152921504606846976⟩, ⟨(-805467048845 : ℚ) / 1152921504606846976, (402733524433 : ℚ) / 576460752303423488⟩, ⟨(-261645639167 : ℚ) / 1152921504606846976, (261645639179 : ℚ) / 1152921504606846976⟩], ![⟨(-5599674227293 : ℚ) / 288230376151711744, (22398696908241 : ℚ) / 1152921504606846976⟩, ⟨(-2786246008199 : ℚ) / 576460752303423488, (348280751023 : ℚ) / 72057594037927936⟩, ⟨(-445439759393 : ℚ) / 288230376151711744, (111359939847 : ℚ) / 72057594037927936⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state123, box123⟩

end ABCFlow.Leg2Tangent.Q3
