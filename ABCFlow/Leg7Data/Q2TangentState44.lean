/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-122728855 : ℚ) / 1152921504606846976, (61364571 : ℚ) / 576460752303423488⟩, ⟨(-28430633 : ℚ) / 1152921504606846976, (28430659 : ℚ) / 1152921504606846976⟩, ⟨(-19272475 : ℚ) / 1152921504606846976, (9636237 : ℚ) / 576460752303423488⟩], ![⟨(-3420704671 : ℚ) / 288230376151711744, (6841409491 : ℚ) / 576460752303423488⟩, ⟨(-834314651 : ℚ) / 576460752303423488, (1668629323 : ℚ) / 1152921504606846976⟩, ⟨(-170534823 : ℚ) / 288230376151711744, (682139291 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state44, box44⟩

end ABCFlow.Leg7Tangent.Q2
