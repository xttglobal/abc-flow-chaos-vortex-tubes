/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-15628897 : ℚ) / 576460752303423488, (7814479 : ℚ) / 288230376151711744⟩, ⟨(-9176299 : ℚ) / 1152921504606846976, (4588163 : ℚ) / 576460752303423488⟩, ⟨(-4636427 : ℚ) / 1152921504606846976, (1159107 : ℚ) / 288230376151711744⟩], ![⟨(-2715798773 : ℚ) / 576460752303423488, (2715798693 : ℚ) / 576460752303423488⟩, ⟨(-69272693 : ℚ) / 72057594037927936, (277090765 : ℚ) / 288230376151711744⟩, ⟨(-332854051 : ℚ) / 1152921504606846976, (83213513 : ℚ) / 288230376151711744⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state39, box39⟩

end ABCFlow.Leg4Tangent.Q1
