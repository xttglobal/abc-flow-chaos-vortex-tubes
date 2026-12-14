/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State138
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box138 : Fin 2 → JetChecker.Box := ![![⟨(-60493984481 : ℚ) / 144115188075855872, (120987968793 : ℚ) / 288230376151711744⟩, ⟨(-36193114849 : ℚ) / 288230376151711744, (1131034839 : ℚ) / 9007199254740992⟩, ⟨(-168520086685 : ℚ) / 1152921504606846976, (168520086687 : ℚ) / 1152921504606846976⟩], ![⟨(-2881514663583 : ℚ) / 576460752303423488, (2881514663509 : ℚ) / 576460752303423488⟩, ⟨(-538521720957 : ℚ) / 576460752303423488, (269260860471 : ℚ) / 288230376151711744⟩, ⟨(-530715871905 : ℚ) / 576460752303423488, (1061431743803 : ℚ) / 1152921504606846976⟩]]

def state138 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state138, box138⟩

end ABCFlow.Leg6Tangent.Q3
