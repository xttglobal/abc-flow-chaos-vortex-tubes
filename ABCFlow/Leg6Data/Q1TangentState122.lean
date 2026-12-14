/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-783723610233 : ℚ) / 1152921504606846976, (783723615675 : ℚ) / 1152921504606846976⟩, ⟨(-15199950637 : ℚ) / 576460752303423488, (30399901395 : ℚ) / 1152921504606846976⟩, ⟨(-9638573529 : ℚ) / 576460752303423488, (19277147059 : ℚ) / 1152921504606846976⟩], ![⟨(-6249442716615 : ℚ) / 576460752303423488, (12498885427855 : ℚ) / 1152921504606846976⟩, ⟨(-328660206527 : ℚ) / 1152921504606846976, (164330103223 : ℚ) / 576460752303423488⟩, ⟨(-31689608149 : ℚ) / 288230376151711744, (63379216297 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state122, box122⟩

end ABCFlow.Leg6Tangent.Q1
