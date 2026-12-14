/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-168100515537 : ℚ) / 288230376151711744, (672402062861 : ℚ) / 1152921504606846976⟩, ⟨(-91810080489 : ℚ) / 1152921504606846976, (91810080495 : ℚ) / 1152921504606846976⟩, ⟨(-28986405193 : ℚ) / 576460752303423488, (57972810381 : ℚ) / 1152921504606846976⟩], ![⟨(-5060513827781 : ℚ) / 1152921504606846976, (632564228619 : ℚ) / 144115188075855872⟩, ⟨(-658755061469 : ℚ) / 1152921504606846976, (658755061463 : ℚ) / 1152921504606846976⟩, ⟨(-412764023449 : ℚ) / 1152921504606846976, (412764023455 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state93, box93⟩

end ABCFlow.Leg8Tangent.Q3
