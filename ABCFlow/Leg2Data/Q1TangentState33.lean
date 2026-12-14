/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-275305 : ℚ) / 36028797018963968, (2202435 : ℚ) / 288230376151711744⟩, ⟨(-2327443 : ℚ) / 576460752303423488, (4654871 : ℚ) / 1152921504606846976⟩, ⟨(-722225 : ℚ) / 576460752303423488, (722225 : ℚ) / 576460752303423488⟩], ![⟨(-1719019051 : ℚ) / 1152921504606846976, (859509517 : ℚ) / 576460752303423488⟩, ⟨(-404140925 : ℚ) / 576460752303423488, (404140923 : ℚ) / 576460752303423488⟩, ⟨(-85957821 : ℚ) / 576460752303423488, (85957821 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state33, box33⟩

end ABCFlow.Leg2Tangent.Q1
