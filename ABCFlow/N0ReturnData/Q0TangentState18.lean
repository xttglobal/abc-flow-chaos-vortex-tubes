/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-517277 : ℚ) / 1152921504606846976, (517279 : ℚ) / 1152921504606846976⟩, ⟨(-202683 : ℚ) / 576460752303423488, (405365 : ℚ) / 1152921504606846976⟩, ⟨(-108189 : ℚ) / 1152921504606846976, (108189 : ℚ) / 1152921504606846976⟩], ![⟨(-15082179 : ℚ) / 144115188075855872, (60328717 : ℚ) / 576460752303423488⟩, ⟨(-94601275 : ℚ) / 1152921504606846976, (47300637 : ℚ) / 576460752303423488⟩, ⟨(-24797385 : ℚ) / 1152921504606846976, (12398693 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state18, box18⟩

end ABCFlow.N0ReturnTangent.Q0
