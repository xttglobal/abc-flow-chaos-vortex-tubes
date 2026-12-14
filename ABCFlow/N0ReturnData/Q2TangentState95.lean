/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-685538376909 : ℚ) / 1152921504606846976, (171384593221 : ℚ) / 288230376151711744⟩, ⟨(-39425713311 : ℚ) / 576460752303423488, (78851426623 : ℚ) / 1152921504606846976⟩, ⟨(-58642566559 : ℚ) / 1152921504606846976, (29321283279 : ℚ) / 576460752303423488⟩], ![⟨(-5517940607859 : ℚ) / 1152921504606846976, (5517940609365 : ℚ) / 1152921504606846976⟩, ⟨(-596758055821 : ℚ) / 1152921504606846976, (596758055819 : ℚ) / 1152921504606846976⟩, ⟨(-437584575735 : ℚ) / 1152921504606846976, (54698071967 : ℚ) / 144115188075855872⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state95, box95⟩

end ABCFlow.N0ReturnTangent.Q2
