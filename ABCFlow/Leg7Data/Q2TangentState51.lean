/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-288621 : ℚ) / 562949953421312, (73887085 : ℚ) / 144115188075855872⟩, ⟨(-138608951 : ℚ) / 1152921504606846976, (69304485 : ℚ) / 576460752303423488⟩, ⟨(-120920099 : ℚ) / 1152921504606846976, (120920097 : ℚ) / 1152921504606846976⟩], ![⟨(-45110942991 : ℚ) / 1152921504606846976, (22555471947 : ℚ) / 576460752303423488⟩, ⟨(-2903469425 : ℚ) / 1152921504606846976, (2903469441 : ℚ) / 1152921504606846976⟩, ⟨(-1863237287 : ℚ) / 1152921504606846976, (232904661 : ℚ) / 144115188075855872⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state51, box51⟩

end ABCFlow.Leg7Tangent.Q2
