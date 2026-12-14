/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-599319420907 : ℚ) / 1152921504606846976, (599319422543 : ℚ) / 1152921504606846976⟩, ⟨(-17959868197 : ℚ) / 288230376151711744, (35919736399 : ℚ) / 576460752303423488⟩, ⟨(-26169816061 : ℚ) / 576460752303423488, (26169816055 : ℚ) / 576460752303423488⟩], ![⟨(-5576009146205 : ℚ) / 1152921504606846976, (2788004570999 : ℚ) / 576460752303423488⟩, ⟨(-613229875505 : ℚ) / 1152921504606846976, (306614937759 : ℚ) / 576460752303423488⟩, ⟨(-218312932103 : ℚ) / 576460752303423488, (218312932095 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state97, box97⟩

end ABCFlow.Leg3Tangent.Q3
