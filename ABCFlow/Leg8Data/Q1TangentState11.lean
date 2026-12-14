/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-173453 : ℚ) / 1152921504606846976, (173453 : ℚ) / 1152921504606846976⟩, ⟨(-137049 : ℚ) / 1152921504606846976, (17131 : ℚ) / 144115188075855872⟩, ⟨(-6179 : ℚ) / 72057594037927936, (98867 : ℚ) / 1152921504606846976⟩], ![⟨(-148981 : ℚ) / 4503599627370496, (38139135 : ℚ) / 1152921504606846976⟩, ⟨(-30252177 : ℚ) / 1152921504606846976, (15126089 : ℚ) / 576460752303423488⟩, ⟨(-21889199 : ℚ) / 1152921504606846976, (10944599 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state11, box11⟩

end ABCFlow.Leg8Tangent.Q1
