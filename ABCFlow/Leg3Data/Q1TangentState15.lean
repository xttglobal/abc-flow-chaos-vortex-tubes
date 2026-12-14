/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-77253 : ℚ) / 288230376151711744, (309021 : ℚ) / 1152921504606846976⟩, ⟨(-54127 : ℚ) / 288230376151711744, (216507 : ℚ) / 1152921504606846976⟩, ⟨(-46265 : ℚ) / 576460752303423488, (92533 : ℚ) / 1152921504606846976⟩], ![⟨(-10474675 : ℚ) / 144115188075855872, (20949351 : ℚ) / 288230376151711744⟩, ⟨(-14707373 : ℚ) / 288230376151711744, (29414747 : ℚ) / 576460752303423488⟩, ⟨(-25151231 : ℚ) / 1152921504606846976, (98247 : ℚ) / 4503599627370496⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state15, box15⟩

end ABCFlow.Leg3Tangent.Q1
