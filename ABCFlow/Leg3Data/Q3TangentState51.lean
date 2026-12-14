/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-473357195 : ℚ) / 1152921504606846976, (236678737 : ℚ) / 576460752303423488⟩, ⟨(-113369391 : ℚ) / 1152921504606846976, (113369395 : ℚ) / 1152921504606846976⟩, ⟨(-99063113 : ℚ) / 1152921504606846976, (12382889 : ℚ) / 144115188075855872⟩], ![⟨(-10547865967 : ℚ) / 288230376151711744, (1318483225 : ℚ) / 36028797018963968⟩, ⟨(-76302623 : ℚ) / 36028797018963968, (1220841959 : ℚ) / 576460752303423488⟩, ⟨(-1609107969 : ℚ) / 1152921504606846976, (1609107969 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state51, box51⟩

end ABCFlow.Leg3Tangent.Q3
