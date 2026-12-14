/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-726956008711 : ℚ) / 1152921504606846976, (90869501939 : ℚ) / 144115188075855872⟩, ⟨(-14106344145 : ℚ) / 288230376151711744, (28212688383 : ℚ) / 576460752303423488⟩, ⟨(-37297939579 : ℚ) / 1152921504606846976, (9324484895 : ℚ) / 288230376151711744⟩], ![⟨(-5702185189005 : ℚ) / 576460752303423488, (5702185191033 : ℚ) / 576460752303423488⟩, ⟨(-503629937799 : ℚ) / 1152921504606846976, (251814968951 : ℚ) / 576460752303423488⟩, ⟨(-239025524775 : ℚ) / 1152921504606846976, (239025524775 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state126, box126⟩

end ABCFlow.Leg6Tangent.Q2
