/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-472781006527 : ℚ) / 1152921504606846976, (118195251737 : ℚ) / 288230376151711744⟩, ⟨(-309693681553 : ℚ) / 1152921504606846976, (309693681571 : ℚ) / 1152921504606846976⟩, ⟨(-42290205741 : ℚ) / 288230376151711744, (21145102869 : ℚ) / 144115188075855872⟩], ![⟨(-3414518097279 : ℚ) / 1152921504606846976, (3414518097969 : ℚ) / 1152921504606846976⟩, ⟨(-1936134930577 : ℚ) / 1152921504606846976, (968067465285 : ℚ) / 576460752303423488⟩, ⟨(-62476256321 : ℚ) / 72057594037927936, (999620101143 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state106, box106⟩

end ABCFlow.Leg8Tangent.Q3
