/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State183
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box183 : Fin 2 → JetChecker.Box := ![![⟨(-2910686086783 : ℚ) / 288230376151711744, (5821372174877 : ℚ) / 576460752303423488⟩, ⟨(-361260421181 : ℚ) / 144115188075855872, (2890083369465 : ℚ) / 1152921504606846976⟩, ⟨(-1992361103839 : ℚ) / 1152921504606846976, (1992361103865 : ℚ) / 1152921504606846976⟩], ![⟨(-64025565705345 : ℚ) / 1152921504606846976, (64025565702695 : ℚ) / 1152921504606846976⟩, ⟨(-901843723659 : ℚ) / 72057594037927936, (14429499578545 : ℚ) / 1152921504606846976⟩, ⟨(-38208849643 : ℚ) / 4503599627370496, (4890732754291 : ℚ) / 576460752303423488⟩]]

def state183 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state183, box183⟩

end ABCFlow.Leg6Tangent.Q1
