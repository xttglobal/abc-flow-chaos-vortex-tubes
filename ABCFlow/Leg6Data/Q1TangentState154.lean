/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State154
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box154 : Fin 2 → JetChecker.Box := ![![⟨(-895501960397 : ℚ) / 288230376151711744, (1791003924887 : ℚ) / 576460752303423488⟩, ⟨(-307170917465 : ℚ) / 1152921504606846976, (307170917527 : ℚ) / 1152921504606846976⟩, ⟨(-83776607671 : ℚ) / 576460752303423488, (167553215351 : ℚ) / 1152921504606846976⟩], ![⟨(-36872850232637 : ℚ) / 1152921504606846976, (18436425112077 : ℚ) / 576460752303423488⟩, ⟨(-962138807813 : ℚ) / 576460752303423488, (481069403897 : ℚ) / 288230376151711744⟩, ⟨(-991498153999 : ℚ) / 1152921504606846976, (991498153995 : ℚ) / 1152921504606846976⟩]]

def state154 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state154, box154⟩

end ABCFlow.Leg6Tangent.Q1
