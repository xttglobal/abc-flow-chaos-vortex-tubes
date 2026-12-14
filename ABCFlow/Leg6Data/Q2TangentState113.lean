/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-69049786687 : ℚ) / 288230376151711744, (276199149481 : ℚ) / 1152921504606846976⟩, ⟨(-26508064935 : ℚ) / 1152921504606846976, (6627016313 : ℚ) / 288230376151711744⟩, ⟨(-1092232487 : ℚ) / 1152921504606846976, (1092232487 : ℚ) / 1152921504606846976⟩], ![⟨(-4485957668771 : ℚ) / 1152921504606846976, (2242978835201 : ℚ) / 576460752303423488⟩, ⟨(-414136023975 : ℚ) / 1152921504606846976, (414136024149 : ℚ) / 1152921504606846976⟩, ⟨(-9087762295 : ℚ) / 1152921504606846976, (9087762297 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state113, box113⟩

end ABCFlow.Leg6Tangent.Q2
