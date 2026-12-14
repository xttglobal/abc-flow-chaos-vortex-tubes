/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1098986183681 : ℚ) / 1152921504606846976, (1098986182819 : ℚ) / 1152921504606846976⟩, ⟨(-797299723979 : ℚ) / 1152921504606846976, (398649862003 : ℚ) / 576460752303423488⟩, ⟨(-22577351383 : ℚ) / 72057594037927936, (361237622159 : ℚ) / 1152921504606846976⟩], ![⟨(-7632951593893 : ℚ) / 1152921504606846976, (7632951593501 : ℚ) / 1152921504606846976⟩, ⟨(-5320012493765 : ℚ) / 1152921504606846976, (5320012493733 : ℚ) / 1152921504606846976⟩, ⟨(-2364610572575 : ℚ) / 1152921504606846976, (2364610572523 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state118, box118⟩

end ABCFlow.Leg4Tangent.Q0
