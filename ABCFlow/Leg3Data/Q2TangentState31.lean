/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-4951425 : ℚ) / 1152921504606846976, (2475701 : ℚ) / 576460752303423488⟩, ⟨(-100567 : ℚ) / 36028797018963968, (804531 : ℚ) / 288230376151711744⟩, ⟨(-6685 : ℚ) / 9007199254740992, (855679 : ℚ) / 1152921504606846976⟩], ![⟨(-556352667 : ℚ) / 576460752303423488, (556352671 : ℚ) / 576460752303423488⟩, ⟨(-336777617 : ℚ) / 576460752303423488, (168388807 : ℚ) / 288230376151711744⟩, ⟨(-130828955 : ℚ) / 1152921504606846976, (32707239 : ℚ) / 288230376151711744⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state31, box31⟩

end ABCFlow.Leg3Tangent.Q2
