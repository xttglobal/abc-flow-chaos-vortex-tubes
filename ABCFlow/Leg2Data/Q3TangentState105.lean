/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-196649461089 : ℚ) / 576460752303423488, (24581182637 : ℚ) / 72057594037927936⟩, ⟨(-27940503761 : ℚ) / 144115188075855872, (223524030085 : ℚ) / 1152921504606846976⟩, ⟨(-13507133263 : ℚ) / 144115188075855872, (27014266527 : ℚ) / 288230376151711744⟩], ![⟨(-1662281465861 : ℚ) / 576460752303423488, (3324562930185 : ℚ) / 1152921504606846976⟩, ⟨(-813867884181 : ℚ) / 576460752303423488, (813867884189 : ℚ) / 576460752303423488⟩, ⟨(-371494224769 : ℚ) / 576460752303423488, (742988449529 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state105, box105⟩

end ABCFlow.Leg2Tangent.Q3
