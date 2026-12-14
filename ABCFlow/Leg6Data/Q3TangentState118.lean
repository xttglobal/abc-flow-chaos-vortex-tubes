/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-567451201051 : ℚ) / 1152921504606846976, (567451199529 : ℚ) / 1152921504606846976⟩, ⟨(-25009870555 : ℚ) / 1152921504606846976, (12504935275 : ℚ) / 576460752303423488⟩, ⟨(-5335301399 : ℚ) / 1152921504606846976, (2667650699 : ℚ) / 576460752303423488⟩], ![⟨(-9150167486673 : ℚ) / 1152921504606846976, (4575083743137 : ℚ) / 576460752303423488⟩, ⟨(-342271011679 : ℚ) / 1152921504606846976, (85567752913 : ℚ) / 288230376151711744⟩, ⟨(-36885575913 : ℚ) / 1152921504606846976, (4610696989 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state118, box118⟩

end ABCFlow.Leg6Tangent.Q3
