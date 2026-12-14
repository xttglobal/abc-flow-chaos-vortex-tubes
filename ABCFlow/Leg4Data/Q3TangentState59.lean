/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-3319643411 : ℚ) / 1152921504606846976, (1659820341 : ℚ) / 576460752303423488⟩, ⟨(-1539607785 : ℚ) / 1152921504606846976, (1539607775 : ℚ) / 1152921504606846976⟩, ⟨(-1330977549 : ℚ) / 1152921504606846976, (332744387 : ℚ) / 288230376151711744⟩], ![⟨(-76197341547 : ℚ) / 576460752303423488, (76197342443 : ℚ) / 576460752303423488⟩, ⟨(-8357439243 : ℚ) / 576460752303423488, (2089359811 : ℚ) / 144115188075855872⟩, ⟨(-14053222487 : ℚ) / 1152921504606846976, (14053222485 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state59, box59⟩

end ABCFlow.Leg4Tangent.Q3
