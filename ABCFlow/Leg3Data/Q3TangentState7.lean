/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-49825 : ℚ) / 1152921504606846976, (24913 : ℚ) / 576460752303423488⟩, ⟨(-1461 : ℚ) / 36028797018963968, (46755 : ℚ) / 1152921504606846976⟩, ⟨(-1283 : ℚ) / 36028797018963968, (1283 : ℚ) / 36028797018963968⟩], ![⟨(-13255871 : ℚ) / 1152921504606846976, (6627935 : ℚ) / 576460752303423488⟩, ⟨(-12509283 : ℚ) / 1152921504606846976, (390915 : ℚ) / 36028797018963968⟩, ⟨(-11002449 : ℚ) / 1152921504606846976, (11002449 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state7, box7⟩

end ABCFlow.Leg3Tangent.Q3
