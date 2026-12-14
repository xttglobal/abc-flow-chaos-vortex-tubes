/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-92028625909 : ℚ) / 144115188075855872, (368114503845 : ℚ) / 576460752303423488⟩, ⟨(-693210165493 : ℚ) / 1152921504606846976, (693210165483 : ℚ) / 1152921504606846976⟩, ⟨(-387332784497 : ℚ) / 1152921504606846976, (387332784471 : ℚ) / 1152921504606846976⟩], ![⟨(-1238888951387 : ℚ) / 288230376151711744, (2477777903049 : ℚ) / 576460752303423488⟩, ⟨(-4439417657821 : ℚ) / 1152921504606846976, (4439417657833 : ℚ) / 1152921504606846976⟩, ⟨(-2431018986001 : ℚ) / 1152921504606846976, (2431018986027 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state115, box115⟩

end ABCFlow.N0ReturnTangent.Q1
