/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-219 : ℚ) / 140737488355328, (897019 : ℚ) / 576460752303423488⟩, ⟨(-347265 : ℚ) / 288230376151711744, (347261 : ℚ) / 288230376151711744⟩, ⟨(-276965 : ℚ) / 1152921504606846976, (276967 : ℚ) / 1152921504606846976⟩], ![⟨(-226880505 : ℚ) / 576460752303423488, (113440255 : ℚ) / 288230376151711744⟩, ⟨(-21766825 : ℚ) / 72057594037927936, (348269195 : ℚ) / 1152921504606846976⟩, ⟨(-60125363 : ℚ) / 1152921504606846976, (15031341 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state26, box26⟩

end ABCFlow.Leg3Tangent.Q2
