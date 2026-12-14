/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-1086125 : ℚ) / 288230376151711744, (543061 : ℚ) / 144115188075855872⟩, ⟨(-1478467 : ℚ) / 576460752303423488, (2956919 : ℚ) / 1152921504606846976⟩, ⟨(-366493 : ℚ) / 576460752303423488, (91623 : ℚ) / 144115188075855872⟩], ![⟨(-936770877 : ℚ) / 1152921504606846976, (468385433 : ℚ) / 576460752303423488⟩, ⟨(-604374355 : ℚ) / 1152921504606846976, (37773397 : ℚ) / 72057594037927936⟩, ⟨(-113139031 : ℚ) / 1152921504606846976, (113139031 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state30, box30⟩

end ABCFlow.Leg2Tangent.Q1
