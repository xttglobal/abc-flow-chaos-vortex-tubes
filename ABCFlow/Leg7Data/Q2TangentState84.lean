/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-224275401559 : ℚ) / 1152921504606846976, (112137701597 : ℚ) / 576460752303423488⟩, ⟨(-91791421431 : ℚ) / 1152921504606846976, (22947855359 : ℚ) / 288230376151711744⟩, ⟨(-93319036649 : ℚ) / 1152921504606846976, (93319036651 : ℚ) / 1152921504606846976⟩], ![⟨(-1793310402289 : ℚ) / 1152921504606846976, (1793310404011 : ℚ) / 1152921504606846976⟩, ⟨(-350783144959 : ℚ) / 576460752303423488, (701566289903 : ℚ) / 1152921504606846976⟩, ⟨(-712353087911 : ℚ) / 1152921504606846976, (712353087939 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state84, box84⟩

end ABCFlow.Leg7Tangent.Q2
