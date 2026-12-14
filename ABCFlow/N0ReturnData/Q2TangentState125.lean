/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4716013284901 : ℚ) / 1152921504606846976, (589501660371 : ℚ) / 144115188075855872⟩, ⟨(-409875380951 : ℚ) / 576460752303423488, (409875380951 : ℚ) / 576460752303423488⟩, ⟨(-244772879657 : ℚ) / 1152921504606846976, (61193219913 : ℚ) / 288230376151711744⟩], ![⟨(-7659560950467 : ℚ) / 288230376151711744, (15319121901317 : ℚ) / 576460752303423488⟩, ⟨(-2611574036129 : ℚ) / 576460752303423488, (5223148072249 : ℚ) / 1152921504606846976⟩, ⟨(-1535090892325 : ℚ) / 1152921504606846976, (1535090892321 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state125, box125⟩

end ABCFlow.N0ReturnTangent.Q2
