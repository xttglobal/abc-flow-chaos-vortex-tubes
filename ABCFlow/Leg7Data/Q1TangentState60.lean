/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-2899446895 : ℚ) / 576460752303423488, (2899444603 : ℚ) / 576460752303423488⟩, ⟨(-2889180197 : ℚ) / 1152921504606846976, (722295045 : ℚ) / 288230376151711744⟩, ⟨(-2691064589 : ℚ) / 1152921504606846976, (672766147 : ℚ) / 288230376151711744⟩], ![⟨(-95042545967 : ℚ) / 576460752303423488, (190085092407 : ℚ) / 1152921504606846976⟩, ⟨(-13971547221 : ℚ) / 576460752303423488, (6985773611 : ℚ) / 288230376151711744⟩, ⟨(-3184092161 : ℚ) / 144115188075855872, (25472737289 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state60, box60⟩

end ABCFlow.Leg7Tangent.Q1
