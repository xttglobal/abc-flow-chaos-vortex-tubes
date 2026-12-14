/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-526953 : ℚ) / 1152921504606846976, (263473 : ℚ) / 576460752303423488⟩, ⟨(-101349 : ℚ) / 288230376151711744, (50673 : ℚ) / 144115188075855872⟩, ⟨(-13629 : ℚ) / 144115188075855872, (54515 : ℚ) / 576460752303423488⟩], ![⟨(-119536725 : ℚ) / 1152921504606846976, (119536727 : ℚ) / 1152921504606846976⟩, ⟨(-91997631 : ℚ) / 1152921504606846976, (45998815 : ℚ) / 576460752303423488⟩, ⟨(-12190605 : ℚ) / 576460752303423488, (3047651 : ℚ) / 144115188075855872⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state18, box18⟩

end ABCFlow.Leg7Tangent.Q1
