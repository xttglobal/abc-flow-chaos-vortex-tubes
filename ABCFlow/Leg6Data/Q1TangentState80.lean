/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-1816434799 : ℚ) / 576460752303423488, (3632869585 : ℚ) / 1152921504606846976⟩, ⟨(-120387487 : ℚ) / 72057594037927936, (240774975 : ℚ) / 144115188075855872⟩, ⟨(-1392561345 : ℚ) / 1152921504606846976, (1392561327 : ℚ) / 1152921504606846976⟩], ![⟨(-73202598447 : ℚ) / 1152921504606846976, (73202598357 : ℚ) / 1152921504606846976⟩, ⟨(-7678563555 : ℚ) / 288230376151711744, (30714254223 : ℚ) / 1152921504606846976⟩, ⟨(-5555892617 : ℚ) / 288230376151711744, (11111785241 : ℚ) / 576460752303423488⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state80, box80⟩

end ABCFlow.Leg6Tangent.Q1
