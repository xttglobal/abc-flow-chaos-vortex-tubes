/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-590587631 : ℚ) / 1152921504606846976, (590586825 : ℚ) / 1152921504606846976⟩, ⟨(-69271139 : ℚ) / 576460752303423488, (138542253 : ℚ) / 1152921504606846976⟩, ⟨(-120864813 : ℚ) / 1152921504606846976, (60432407 : ℚ) / 576460752303423488⟩], ![⟨(-22529419713 : ℚ) / 576460752303423488, (11264709865 : ℚ) / 288230376151711744⟩, ⟨(-361874647 : ℚ) / 144115188075855872, (1447498589 : ℚ) / 576460752303423488⟩, ⟨(-1858506799 : ℚ) / 1152921504606846976, (116156675 : ℚ) / 72057594037927936⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state51, box51⟩

end ABCFlow.Leg7Tangent.Q0
