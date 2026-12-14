/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-133459596619 : ℚ) / 288230376151711744, (533838387285 : ℚ) / 1152921504606846976⟩, ⟨(-79858303669 : ℚ) / 1152921504606846976, (79858303675 : ℚ) / 1152921504606846976⟩, ⟨(-47838030719 : ℚ) / 1152921504606846976, (47838030719 : ℚ) / 1152921504606846976⟩], ![⟨(-4314160415503 : ℚ) / 1152921504606846976, (269635025809 : ℚ) / 72057594037927936⟩, ⟨(-153909363967 : ℚ) / 288230376151711744, (615637455861 : ℚ) / 1152921504606846976⟩, ⟨(-366638292587 : ℚ) / 1152921504606846976, (366638292587 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state92, box92⟩

end ABCFlow.N0ReturnTangent.Q3
