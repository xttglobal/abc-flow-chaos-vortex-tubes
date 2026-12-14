/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-3309772853195 : ℚ) / 576460752303423488, (3309772852019 : ℚ) / 576460752303423488⟩, ⟨(-291799076697 : ℚ) / 288230376151711744, (1167196306751 : ℚ) / 1152921504606846976⟩, ⟨(-390954808759 : ℚ) / 1152921504606846976, (195477404371 : ℚ) / 576460752303423488⟩], ![⟨(-42156632183345 : ℚ) / 1152921504606846976, (42156632183307 : ℚ) / 1152921504606846976⟩, ⟨(-7292951912477 : ℚ) / 1152921504606846976, (3646475956259 : ℚ) / 576460752303423488⟩, ⟨(-1202800386209 : ℚ) / 576460752303423488, (601400193111 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state126, box126⟩

end ABCFlow.Leg7Tangent.Q0
