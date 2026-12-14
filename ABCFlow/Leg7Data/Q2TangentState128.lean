/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-1039878367445 : ℚ) / 144115188075855872, (8319026942913 : ℚ) / 1152921504606846976⟩, ⟨(-538938754769 : ℚ) / 576460752303423488, (538938754767 : ℚ) / 576460752303423488⟩, ⟨(-41060396615 : ℚ) / 144115188075855872, (328483172919 : ℚ) / 1152921504606846976⟩], ![⟨(-53155746010981 : ℚ) / 1152921504606846976, (13288936503549 : ℚ) / 288230376151711744⟩, ⟨(-6754818224355 : ℚ) / 1152921504606846976, (6754818224401 : ℚ) / 1152921504606846976⟩, ⟨(-2026705181283 : ℚ) / 1152921504606846976, (1013352590655 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state128, box128⟩

end ABCFlow.Leg7Tangent.Q2
