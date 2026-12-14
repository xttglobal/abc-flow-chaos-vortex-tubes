/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-19082093 : ℚ) / 144115188075855872, (152656435 : ℚ) / 1152921504606846976⟩, ⟨(-33679079 : ℚ) / 1152921504606846976, (33679047 : ℚ) / 1152921504606846976⟩, ⟨(-190005 : ℚ) / 9007199254740992, (12160321 : ℚ) / 576460752303423488⟩], ![⟨(-8110163569 : ℚ) / 576460752303423488, (16220327151 : ℚ) / 1152921504606846976⟩, ⟨(-1727099907 : ℚ) / 1152921504606846976, (863549955 : ℚ) / 576460752303423488⟩, ⟨(-758564569 : ℚ) / 1152921504606846976, (379282285 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state45, box45⟩

end ABCFlow.Leg7Tangent.Q0
