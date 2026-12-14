/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-493458915 : ℚ) / 72057594037927936, (3947671317 : ℚ) / 576460752303423488⟩, ⟨(-9799087009 : ℚ) / 1152921504606846976, (9799087095 : ℚ) / 1152921504606846976⟩, ⟨(-227624873 : ℚ) / 576460752303423488, (455249743 : ℚ) / 1152921504606846976⟩], ![⟨(-144360964171 : ℚ) / 1152921504606846976, (72180482025 : ℚ) / 576460752303423488⟩, ⟨(-156671368803 : ℚ) / 1152921504606846976, (156671368745 : ℚ) / 1152921504606846976⟩, ⟨(-914407967 : ℚ) / 144115188075855872, (1828815935 : ℚ) / 288230376151711744⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state92, box92⟩

end ABCFlow.Leg6Tangent.Q1
