/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7294749 : ℚ) / 1152921504606846976, (7294785 : ℚ) / 1152921504606846976⟩, ⟨(-2392219 : ℚ) / 576460752303423488, (4784469 : ℚ) / 1152921504606846976⟩, ⟨(-334767 : ℚ) / 288230376151711744, (669533 : ℚ) / 576460752303423488⟩], ![⟨(-1361178359 : ℚ) / 1152921504606846976, (680589199 : ℚ) / 576460752303423488⟩, ⟨(-413784209 : ℚ) / 576460752303423488, (827568445 : ℚ) / 1152921504606846976⟩, ⟨(-21407647 : ℚ) / 144115188075855872, (171261175 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state32, box32⟩

end ABCFlow.Leg7Tangent.Q2
