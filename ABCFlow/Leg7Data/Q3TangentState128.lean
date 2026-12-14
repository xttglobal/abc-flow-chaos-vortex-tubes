/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-4182414062487 : ℚ) / 576460752303423488, (4182414062119 : ℚ) / 576460752303423488⟩, ⟨(-542880522607 : ℚ) / 576460752303423488, (135720130653 : ℚ) / 144115188075855872⟩, ⟨(-331396958757 : ℚ) / 1152921504606846976, (165698479381 : ℚ) / 576460752303423488⟩], ![⟨(-6693184746109 : ℚ) / 144115188075855872, (13386369492711 : ℚ) / 288230376151711744⟩, ⟨(-6817113054687 : ℚ) / 1152921504606846976, (3408556527371 : ℚ) / 576460752303423488⟩, ⟨(-2048687744613 : ℚ) / 1152921504606846976, (2048687744643 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state128, box128⟩

end ABCFlow.Leg7Tangent.Q3
