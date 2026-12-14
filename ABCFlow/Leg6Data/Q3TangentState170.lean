/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State170
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box170 : Fin 2 → JetChecker.Box := ![![⟨(-866879218673 : ℚ) / 576460752303423488, (1733758436009 : ℚ) / 1152921504606846976⟩, ⟨(-1167976602309 : ℚ) / 1152921504606846976, (1167976602321 : ℚ) / 1152921504606846976⟩, ⟨(-466698140349 : ℚ) / 576460752303423488, (466698140355 : ℚ) / 576460752303423488⟩], ![⟨(-7940840569059 : ℚ) / 576460752303423488, (1985210142227 : ℚ) / 144115188075855872⟩, ⟨(-3108084202059 : ℚ) / 576460752303423488, (1554042101025 : ℚ) / 288230376151711744⟩, ⟨(-4608612856139 : ℚ) / 1152921504606846976, (4608612856137 : ℚ) / 1152921504606846976⟩]]

def state170 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state170, box170⟩

end ABCFlow.Leg6Tangent.Q3
