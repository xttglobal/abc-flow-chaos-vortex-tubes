/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1636699880889 : ℚ) / 576460752303423488, (1636699881683 : ℚ) / 576460752303423488⟩, ⟨(-1456730414307 : ℚ) / 1152921504606846976, (728365207151 : ℚ) / 576460752303423488⟩, ⟨(-140582763551 : ℚ) / 288230376151711744, (562331054201 : ℚ) / 1152921504606846976⟩], ![⟨(-20998227144057 : ℚ) / 1152921504606846976, (20998227145609 : ℚ) / 1152921504606846976⟩, ⟨(-9156091471309 : ℚ) / 1152921504606846976, (9156091471369 : ℚ) / 1152921504606846976⟩, ⟨(-3479656998715 : ℚ) / 1152921504606846976, (3479656998765 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state121, box121⟩

end ABCFlow.Leg7Tangent.Q2
