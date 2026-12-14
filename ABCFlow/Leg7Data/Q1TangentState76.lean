/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-6934305695 : ℚ) / 144115188075855872, (55474443855 : ℚ) / 1152921504606846976⟩, ⟨(-53075042645 : ℚ) / 1152921504606846976, (53075042619 : ℚ) / 1152921504606846976⟩, ⟨(-50753153961 : ℚ) / 1152921504606846976, (25376576979 : ℚ) / 576460752303423488⟩], ![⟨(-476774436465 : ℚ) / 1152921504606846976, (238387218321 : ℚ) / 576460752303423488⟩, ⟨(-407494426669 : ℚ) / 1152921504606846976, (407494426675 : ℚ) / 1152921504606846976⟩, ⟨(-48437644041 : ℚ) / 144115188075855872, (387501152331 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state76, box76⟩

end ABCFlow.Leg7Tangent.Q1
