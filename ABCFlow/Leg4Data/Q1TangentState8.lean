/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-7179 : ℚ) / 144115188075855872, (28715 : ℚ) / 576460752303423488⟩, ⟨(-14315 : ℚ) / 288230376151711744, (57261 : ℚ) / 1152921504606846976⟩, ⟨(-41257 : ℚ) / 1152921504606846976, (41259 : ℚ) / 1152921504606846976⟩], ![⟨(-8160515 : ℚ) / 576460752303423488, (16321031 : ℚ) / 1152921504606846976⟩, ⟨(-8179837 : ℚ) / 576460752303423488, (2044959 : ℚ) / 144115188075855872⟩, ⟨(-2952687 : ℚ) / 288230376151711744, (5905373 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state8, box8⟩

end ABCFlow.Leg4Tangent.Q1
