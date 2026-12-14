/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4564906341 : ℚ) / 1152921504606846976, (1141226455 : ℚ) / 288230376151711744⟩, ⟨(-1076466075 : ℚ) / 576460752303423488, (538233037 : ℚ) / 288230376151711744⟩, ⟨(-930257029 : ℚ) / 576460752303423488, (930257029 : ℚ) / 576460752303423488⟩], ![⟨(-83539439355 : ℚ) / 576460752303423488, (10442430035 : ℚ) / 72057594037927936⟩, ⟨(-2689387353 : ℚ) / 144115188075855872, (10757549415 : ℚ) / 576460752303423488⟩, ⟨(-9022981175 : ℚ) / 576460752303423488, (18045962351 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state59, box59⟩

end ABCFlow.Leg7Tangent.Q3
