/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-29771145257 : ℚ) / 1152921504606846976, (29771143971 : ℚ) / 1152921504606846976⟩, ⟨(-22565563351 : ℚ) / 576460752303423488, (45131126679 : ℚ) / 1152921504606846976⟩, ⟨(-34731149831 : ℚ) / 1152921504606846976, (34731149829 : ℚ) / 1152921504606846976⟩], ![⟨(-73385067753 : ℚ) / 288230376151711744, (36692533883 : ℚ) / 144115188075855872⟩, ⟨(-86711663423 : ℚ) / 288230376151711744, (346846653701 : ℚ) / 1152921504606846976⟩, ⟨(-265224033283 : ℚ) / 1152921504606846976, (265224033289 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state73, box73⟩

end ABCFlow.Leg7Tangent.Q0
