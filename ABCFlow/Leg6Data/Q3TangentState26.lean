/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-15139483 : ℚ) / 1152921504606846976, (15139505 : ℚ) / 1152921504606846976⟩, ⟨(-1123125 : ℚ) / 144115188075855872, (4492509 : ℚ) / 576460752303423488⟩, ⟨(-5498561 : ℚ) / 1152921504606846976, (2749281 : ℚ) / 576460752303423488⟩], ![⟨(-120824811 : ℚ) / 576460752303423488, (241649627 : ℚ) / 1152921504606846976⟩, ⟨(-151672119 : ℚ) / 1152921504606846976, (18959015 : ℚ) / 144115188075855872⟩, ⟨(-107076811 : ℚ) / 1152921504606846976, (26769203 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state26, box26⟩

end ABCFlow.Leg6Tangent.Q3
