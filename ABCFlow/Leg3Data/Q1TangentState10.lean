/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-108975 : ℚ) / 1152921504606846976, (27245 : ℚ) / 288230376151711744⟩, ⟨(-11645 : ℚ) / 144115188075855872, (46579 : ℚ) / 576460752303423488⟩, ⟨(-69463 : ℚ) / 1152921504606846976, (8683 : ℚ) / 144115188075855872⟩], ![⟨(-229615 : ℚ) / 9007199254740992, (29390721 : ℚ) / 1152921504606846976⟩, ⟨(-25234665 : ℚ) / 1152921504606846976, (12617333 : ℚ) / 576460752303423488⟩, ⟨(-18869163 : ℚ) / 1152921504606846976, (9434583 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state10, box10⟩

end ABCFlow.Leg3Tangent.Q1
