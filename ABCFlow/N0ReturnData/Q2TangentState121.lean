/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2716454100451 : ℚ) / 1152921504606846976, (339556762403 : ℚ) / 144115188075855872⟩, ⟨(-62843679979 : ℚ) / 72057594037927936, (62843679979 : ℚ) / 72057594037927936⟩, ⟨(-21461881507 : ℚ) / 72057594037927936, (343390104105 : ℚ) / 1152921504606846976⟩], ![⟨(-8841820096175 : ℚ) / 576460752303423488, (17683640192835 : ℚ) / 1152921504606846976⟩, ⟨(-6416137728971 : ℚ) / 1152921504606846976, (100252152015 : ℚ) / 18014398509481984⟩, ⟨(-1078245974631 : ℚ) / 576460752303423488, (1078245974629 : ℚ) / 576460752303423488⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state121, box121⟩

end ABCFlow.N0ReturnTangent.Q2
