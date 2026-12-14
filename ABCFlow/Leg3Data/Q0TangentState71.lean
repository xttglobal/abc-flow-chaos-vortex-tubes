/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-7208486989 : ℚ) / 576460752303423488, (14416973709 : ℚ) / 1152921504606846976⟩, ⟨(-22857351457 : ℚ) / 1152921504606846976, (22857351451 : ℚ) / 1152921504606846976⟩, ⟨(-4514864665 : ℚ) / 288230376151711744, (18059458665 : ℚ) / 1152921504606846976⟩], ![⟨(-93866271221 : ℚ) / 576460752303423488, (187732543365 : ℚ) / 1152921504606846976⟩, ⟨(-206388382659 : ℚ) / 1152921504606846976, (51597095669 : ℚ) / 288230376151711744⟩, ⟨(-161956708651 : ℚ) / 1152921504606846976, (161956708651 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state71, box71⟩

end ABCFlow.Leg3Tangent.Q0
