/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-15334265085 : ℚ) / 1152921504606846976, (15334265127 : ℚ) / 1152921504606846976⟩, ⟨(-16918117899 : ℚ) / 1152921504606846976, (16918118111 : ℚ) / 1152921504606846976⟩, ⟨(-4482945 : ℚ) / 18014398509481984, (71727119 : ℚ) / 288230376151711744⟩], ![⟨(-265978306073 : ℚ) / 1152921504606846976, (16623644133 : ℚ) / 72057594037927936⟩, ⟨(-270427358095 : ℚ) / 1152921504606846976, (135213679105 : ℚ) / 576460752303423488⟩, ⟨(-4537778007 : ℚ) / 1152921504606846976, (2268889003 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state97, box97⟩

end ABCFlow.Leg6Tangent.Q2
