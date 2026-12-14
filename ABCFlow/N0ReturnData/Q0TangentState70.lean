/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-15974993855 : ℚ) / 1152921504606846976, (15974993795 : ℚ) / 1152921504606846976⟩, ⟨(-3137924963 : ℚ) / 144115188075855872, (25103399703 : ℚ) / 1152921504606846976⟩, ⟨(-10207412589 : ℚ) / 576460752303423488, (10207412587 : ℚ) / 576460752303423488⟩], ![⟨(-188615345285 : ℚ) / 1152921504606846976, (47153836391 : ℚ) / 288230376151711744⟩, ⟨(-49114764591 : ℚ) / 288230376151711744, (196459058365 : ℚ) / 1152921504606846976⟩, ⟨(-79358379927 : ℚ) / 576460752303423488, (158716759855 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state70, box70⟩

end ABCFlow.N0ReturnTangent.Q0
