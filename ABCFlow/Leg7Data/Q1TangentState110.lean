/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-243286365453 : ℚ) / 576460752303423488, (121643181921 : ℚ) / 288230376151711744⟩, ⟨(-217557366617 : ℚ) / 576460752303423488, (217557366621 : ℚ) / 576460752303423488⟩, ⟨(-371013385365 : ℚ) / 1152921504606846976, (185506692675 : ℚ) / 576460752303423488⟩], ![⟨(-3596181503791 : ℚ) / 1152921504606846976, (3596181504137 : ℚ) / 1152921504606846976⟩, ⟨(-2839064882911 : ℚ) / 1152921504606846976, (354883110363 : ℚ) / 144115188075855872⟩, ⟨(-1148688895299 : ℚ) / 576460752303423488, (143586111913 : ℚ) / 72057594037927936⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state110, box110⟩

end ABCFlow.Leg7Tangent.Q1
