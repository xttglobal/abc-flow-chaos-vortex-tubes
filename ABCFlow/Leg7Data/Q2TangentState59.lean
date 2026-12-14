/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4559544441 : ℚ) / 1152921504606846976, (4559547145 : ℚ) / 1152921504606846976⟩, ⟨(-1075211609 : ℚ) / 576460752303423488, (2150423233 : ℚ) / 1152921504606846976⟩, ⟨(-116183623 : ℚ) / 72057594037927936, (116183623 : ℚ) / 72057594037927936⟩], ![⟨(-83427732669 : ℚ) / 576460752303423488, (166855468141 : ℚ) / 1152921504606846976⟩, ⟨(-2683190175 : ℚ) / 144115188075855872, (21465521409 : ℚ) / 1152921504606846976⟩, ⟨(-4502655341 : ℚ) / 288230376151711744, (18010621365 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state59, box59⟩

end ABCFlow.Leg7Tangent.Q2
