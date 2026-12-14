/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-34265 : ℚ) / 1152921504606846976, (34263 : ℚ) / 1152921504606846976⟩, ⟨(-6667 : ℚ) / 288230376151711744, (6667 : ℚ) / 288230376151711744⟩, ⟨(-3511 : ℚ) / 144115188075855872, (14045 : ℚ) / 576460752303423488⟩], ![⟨(-4776953 : ℚ) / 576460752303423488, (4776953 : ℚ) / 576460752303423488⟩, ⟨(-7475633 : ℚ) / 1152921504606846976, (467227 : ℚ) / 72057594037927936⟩, ⟨(-3940597 : ℚ) / 576460752303423488, (985149 : ℚ) / 144115188075855872⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state5, box5⟩

end ABCFlow.Leg4Tangent.Q1
