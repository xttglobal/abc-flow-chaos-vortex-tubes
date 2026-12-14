/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-159956767 : ℚ) / 1152921504606846976, (159956757 : ℚ) / 1152921504606846976⟩, ⟨(-67320815 : ℚ) / 1152921504606846976, (67320833 : ℚ) / 1152921504606846976⟩, ⟨(-21309581 : ℚ) / 288230376151711744, (21309579 : ℚ) / 288230376151711744⟩], ![⟨(-2353945715 : ℚ) / 576460752303423488, (2353945717 : ℚ) / 576460752303423488⟩, ⟨(-1007558363 : ℚ) / 576460752303423488, (2015116727 : ℚ) / 1152921504606846976⟩, ⟨(-2643241165 : ℚ) / 1152921504606846976, (2643241169 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state43, box43⟩

end ABCFlow.Leg6Tangent.Q3
