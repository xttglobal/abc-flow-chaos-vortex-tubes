/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-22281 : ℚ) / 144115188075855872, (89127 : ℚ) / 576460752303423488⟩, ⟨(-8269 : ℚ) / 72057594037927936, (132301 : ℚ) / 1152921504606846976⟩, ⟨(-22041 : ℚ) / 288230376151711744, (44083 : ℚ) / 576460752303423488⟩], ![⟨(-6034775 : ℚ) / 144115188075855872, (48278203 : ℚ) / 1152921504606846976⟩, ⟨(-35958543 : ℚ) / 1152921504606846976, (2247409 : ℚ) / 72057594037927936⟩, ⟨(-12016553 : ℚ) / 576460752303423488, (6008277 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state12, box12⟩

end ABCFlow.Leg3Tangent.Q1
