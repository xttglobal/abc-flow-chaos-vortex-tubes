/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-26313477 : ℚ) / 1152921504606846976, (13156713 : ℚ) / 576460752303423488⟩, ⟨(-9400221 : ℚ) / 1152921504606846976, (2350051 : ℚ) / 288230376151711744⟩, ⟨(-2019907 : ℚ) / 576460752303423488, (2019907 : ℚ) / 576460752303423488⟩], ![⟨(-238674071 : ℚ) / 72057594037927936, (1909392561 : ℚ) / 576460752303423488⟩, ⟨(-528133495 : ℚ) / 576460752303423488, (132033371 : ℚ) / 144115188075855872⟩, ⟨(-141132651 : ℚ) / 576460752303423488, (141132651 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state37, box37⟩

end ABCFlow.Leg8Tangent.Q2
