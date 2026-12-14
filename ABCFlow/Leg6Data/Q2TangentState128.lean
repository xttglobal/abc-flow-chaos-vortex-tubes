/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-618373585983 : ℚ) / 1152921504606846976, (154593397909 : ℚ) / 288230376151711744⟩, ⟨(-68259191327 : ℚ) / 1152921504606846976, (68259191515 : ℚ) / 1152921504606846976⟩, ⟨(-3059362269 : ℚ) / 72057594037927936, (48949796303 : ℚ) / 1152921504606846976⟩], ![⟨(-9584501465551 : ℚ) / 1152921504606846976, (9584501468923 : ℚ) / 1152921504606846976⟩, ⟨(-578283362661 : ℚ) / 1152921504606846976, (578283362765 : ℚ) / 1152921504606846976⟩, ⟨(-310591140941 : ℚ) / 1152921504606846976, (310591140939 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state128, box128⟩

end ABCFlow.Leg6Tangent.Q2
