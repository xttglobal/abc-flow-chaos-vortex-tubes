/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-906376945 : ℚ) / 576460752303423488, (113297199 : ℚ) / 72057594037927936⟩, ⟨(-44044811 : ℚ) / 72057594037927936, (352358489 : ℚ) / 576460752303423488⟩, ⟨(-2240325 : ℚ) / 4503599627370496, (573523201 : ℚ) / 1152921504606846976⟩], ![⟨(-48205973655 : ℚ) / 576460752303423488, (96411947249 : ℚ) / 1152921504606846976⟩, ⟨(-1051692199 : ℚ) / 144115188075855872, (8413537591 : ℚ) / 1152921504606846976⟩, ⟨(-6392702547 : ℚ) / 1152921504606846976, (3196351273 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state56, box56⟩

end ABCFlow.Leg2Tangent.Q2
