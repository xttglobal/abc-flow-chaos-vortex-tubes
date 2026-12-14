/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-761711 : ℚ) / 1152921504606846976, (190427 : ℚ) / 288230376151711744⟩, ⟨(-618347 : ℚ) / 1152921504606846976, (618349 : ℚ) / 1152921504606846976⟩, ⟨(-15895 : ℚ) / 144115188075855872, (15895 : ℚ) / 144115188075855872⟩], ![⟨(-188015515 : ℚ) / 1152921504606846976, (94007755 : ℚ) / 576460752303423488⟩, ⟨(-152801237 : ℚ) / 1152921504606846976, (152801233 : ℚ) / 1152921504606846976⟩, ⟨(-7435401 : ℚ) / 288230376151711744, (29741605 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state21, box21⟩

end ABCFlow.Leg2Tangent.Q3
