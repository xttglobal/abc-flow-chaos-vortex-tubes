/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-386269151 : ℚ) / 1152921504606846976, (193134557 : ℚ) / 576460752303423488⟩, ⟨(-53032209 : ℚ) / 1152921504606846976, (53032217 : ℚ) / 1152921504606846976⟩, ⟨(-144893465 : ℚ) / 1152921504606846976, (144893453 : ℚ) / 1152921504606846976⟩], ![⟨(-5828350559 : ℚ) / 576460752303423488, (11656701127 : ℚ) / 1152921504606846976⟩, ⟨(-1608202021 : ℚ) / 1152921504606846976, (1608202023 : ℚ) / 1152921504606846976⟩, ⟨(-561856547 : ℚ) / 144115188075855872, (4494852381 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state49, box49⟩

end ABCFlow.Leg6Tangent.Q3
