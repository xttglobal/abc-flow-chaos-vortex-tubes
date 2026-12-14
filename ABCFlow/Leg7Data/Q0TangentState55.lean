/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1598184965 : ℚ) / 1152921504606846976, (99886467 : ℚ) / 72057594037927936⟩, ⟨(-518633025 : ℚ) / 1152921504606846976, (518633005 : ℚ) / 1152921504606846976⟩, ⟨(-54792875 : ℚ) / 144115188075855872, (54792875 : ℚ) / 144115188075855872⟩], ![⟨(-88896713479 : ℚ) / 1152921504606846976, (88896713541 : ℚ) / 1152921504606846976⟩, ⟨(-6641945887 : ℚ) / 1152921504606846976, (6641945891 : ℚ) / 1152921504606846976⟩, ⟨(-4969006321 : ℚ) / 1152921504606846976, (4969006323 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state55, box55⟩

end ABCFlow.Leg7Tangent.Q0
