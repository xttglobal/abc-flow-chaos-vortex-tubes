/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-173337165 : ℚ) / 576460752303423488, (346673587 : ℚ) / 1152921504606846976⟩, ⟨(-74288653 : ℚ) / 1152921504606846976, (74288633 : ℚ) / 1152921504606846976⟩, ⟨(-65622867 : ℚ) / 1152921504606846976, (16405717 : ℚ) / 288230376151711744⟩], ![⟨(-17731436107 : ℚ) / 576460752303423488, (17731436351 : ℚ) / 576460752303423488⟩, ⟨(-1961506533 : ℚ) / 1152921504606846976, (1961506537 : ℚ) / 1152921504606846976⟩, ⟨(-151436033 : ℚ) / 144115188075855872, (1211488265 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state50, box50⟩

end ABCFlow.Leg4Tangent.Q3
