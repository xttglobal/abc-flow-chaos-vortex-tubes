/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2061813 : ℚ) / 1152921504606846976, (2061807 : ℚ) / 1152921504606846976⟩, ⟨(-389407 : ℚ) / 288230376151711744, (1557613 : ℚ) / 1152921504606846976⟩, ⟨(-81079 : ℚ) / 288230376151711744, (162157 : ℚ) / 576460752303423488⟩], ![⟨(-543873203 : ℚ) / 1152921504606846976, (543873199 : ℚ) / 1152921504606846976⟩, ⟨(-404465105 : ℚ) / 1152921504606846976, (404465099 : ℚ) / 1152921504606846976⟩, ⟨(-17639961 : ℚ) / 288230376151711744, (70559845 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state27, box27⟩

end ABCFlow.Leg4Tangent.Q0
