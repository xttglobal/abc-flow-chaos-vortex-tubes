/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2545784066561 : ℚ) / 1152921504606846976, (1272892033323 : ℚ) / 576460752303423488⟩, ⟨(-261876905939 : ℚ) / 288230376151711744, (523753811877 : ℚ) / 576460752303423488⟩, ⟨(-369915299701 : ℚ) / 1152921504606846976, (369915299705 : ℚ) / 1152921504606846976⟩], ![⟨(-2174952600101 : ℚ) / 144115188075855872, (8699810400511 : ℚ) / 576460752303423488⟩, ⟨(-874511288961 : ℚ) / 144115188075855872, (3498045155835 : ℚ) / 576460752303423488⟩, ⟨(-2429004822357 : ℚ) / 1152921504606846976, (607251205585 : ℚ) / 288230376151711744⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state122, box122⟩

end ABCFlow.Leg4Tangent.Q2
