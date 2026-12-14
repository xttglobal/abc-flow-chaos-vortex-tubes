/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State138
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box138 : Fin 2 → JetChecker.Box := ![![⟨(-240765009815 : ℚ) / 576460752303423488, (120382505301 : ℚ) / 288230376151711744⟩, ⟨(-71899273321 : ℚ) / 576460752303423488, (143798546795 : ℚ) / 1152921504606846976⟩, ⟨(-83909538853 : ℚ) / 576460752303423488, (167819077713 : ℚ) / 1152921504606846976⟩], ![⟨(-2863350941631 : ℚ) / 576460752303423488, (1431675470409 : ℚ) / 288230376151711744⟩, ⟨(-1066976879001 : ℚ) / 1152921504606846976, (1066976878901 : ℚ) / 1152921504606846976⟩, ⟨(-527134959695 : ℚ) / 576460752303423488, (527134959691 : ℚ) / 576460752303423488⟩]]

def state138 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state138, box138⟩

end ABCFlow.Leg6Tangent.Q1
