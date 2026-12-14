/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-568127 : ℚ) / 576460752303423488, (8877 : ℚ) / 9007199254740992⟩, ⟨(-910749 : ℚ) / 1152921504606846976, (910747 : ℚ) / 1152921504606846976⟩, ⟨(-43413 : ℚ) / 288230376151711744, (173651 : ℚ) / 1152921504606846976⟩], ![⟨(-313051153 : ℚ) / 1152921504606846976, (156525579 : ℚ) / 576460752303423488⟩, ⟨(-250592203 : ℚ) / 1152921504606846976, (31324025 : ℚ) / 144115188075855872⟩, ⟨(-10893335 : ℚ) / 288230376151711744, (10893335 : ℚ) / 288230376151711744⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state24, box24⟩

end ABCFlow.Leg4Tangent.Q2
