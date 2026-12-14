/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2894589 : ℚ) / 1152921504606846976, (723645 : ℚ) / 288230376151711744⟩, ⟨(-2121743 : ℚ) / 1152921504606846976, (2121729 : ℚ) / 1152921504606846976⟩, ⟨(-116147 : ℚ) / 288230376151711744, (464587 : ℚ) / 1152921504606846976⟩], ![⟨(-656155125 : ℚ) / 1152921504606846976, (164038779 : ℚ) / 288230376151711744⟩, ⟨(-3663095 : ℚ) / 9007199254740992, (468876157 : ℚ) / 1152921504606846976⟩, ⟨(-83099533 : ℚ) / 1152921504606846976, (20774883 : ℚ) / 288230376151711744⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state28, box28⟩

end ABCFlow.Leg2Tangent.Q1
