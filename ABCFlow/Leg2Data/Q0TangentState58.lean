/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-750583375 : ℚ) / 288230376151711744, (3002332973 : ℚ) / 1152921504606846976⟩, ⟨(-1386174963 : ℚ) / 1152921504606846976, (693087479 : ℚ) / 576460752303423488⟩, ⟨(-1207536561 : ℚ) / 1152921504606846976, (1207536563 : ℚ) / 1152921504606846976⟩], ![⟨(-128628136563 : ℚ) / 1152921504606846976, (8039258559 : ℚ) / 72057594037927936⟩, ⟨(-7510719995 : ℚ) / 576460752303423488, (7510719993 : ℚ) / 576460752303423488⟩, ⟨(-12667584525 : ℚ) / 1152921504606846976, (3166896131 : ℚ) / 288230376151711744⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state58, box58⟩

end ABCFlow.Leg2Tangent.Q0
