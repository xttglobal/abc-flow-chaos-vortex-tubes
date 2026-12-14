/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1761833674361 : ℚ) / 1152921504606846976, (220229209177 : ℚ) / 144115188075855872⟩, ⟨(-1020758254675 : ℚ) / 1152921504606846976, (510379127357 : ℚ) / 576460752303423488⟩, ⟨(-385406253495 : ℚ) / 1152921504606846976, (385406253529 : ℚ) / 1152921504606846976⟩], ![⟨(-3016114996479 : ℚ) / 288230376151711744, (1508057498191 : ℚ) / 144115188075855872⟩, ⟨(-6798382826617 : ℚ) / 1152921504606846976, (6798382826567 : ℚ) / 1152921504606846976⟩, ⟨(-630452051465 : ℚ) / 288230376151711744, (630452051451 : ℚ) / 288230376151711744⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state120, box120⟩

end ABCFlow.Leg4Tangent.Q0
