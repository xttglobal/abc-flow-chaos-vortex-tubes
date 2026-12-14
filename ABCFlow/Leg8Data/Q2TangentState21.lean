/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-109019 : ℚ) / 144115188075855872, (436075 : ℚ) / 576460752303423488⟩, ⟨(-44221 : ℚ) / 72057594037927936, (707531 : ℚ) / 1152921504606846976⟩, ⟨(-36433 : ℚ) / 288230376151711744, (36433 : ℚ) / 288230376151711744⟩], ![⟨(-188179921 : ℚ) / 1152921504606846976, (94089967 : ℚ) / 576460752303423488⟩, ⟨(-76415651 : ℚ) / 576460752303423488, (76415645 : ℚ) / 576460752303423488⟩, ⟨(-7457275 : ℚ) / 288230376151711744, (29829103 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state21, box21⟩

end ABCFlow.Leg8Tangent.Q2
