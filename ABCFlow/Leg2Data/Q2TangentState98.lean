/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-648822784837 : ℚ) / 1152921504606846976, (324411394215 : ℚ) / 576460752303423488⟩, ⟨(-84358541623 : ℚ) / 1152921504606846976, (84358541613 : ℚ) / 1152921504606846976⟩, ⟨(-29432796695 : ℚ) / 576460752303423488, (58865593395 : ℚ) / 1152921504606846976⟩], ![⟨(-703332689641 : ℚ) / 144115188075855872, (1406665379233 : ℚ) / 288230376151711744⟩, ⟨(-82619720715 : ℚ) / 144115188075855872, (660957765725 : ℚ) / 1152921504606846976⟩, ⟨(-446175947733 : ℚ) / 1152921504606846976, (446175947731 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state98, box98⟩

end ABCFlow.Leg2Tangent.Q2
