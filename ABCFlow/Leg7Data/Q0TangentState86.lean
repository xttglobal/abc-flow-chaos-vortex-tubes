/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-300724097911 : ℚ) / 1152921504606846976, (9397627999 : ℚ) / 36028797018963968⟩, ⟨(-26191909783 : ℚ) / 288230376151711744, (104767639129 : ℚ) / 1152921504606846976⟩, ⟨(-5167744437 : ℚ) / 72057594037927936, (82683910987 : ℚ) / 1152921504606846976⟩], ![⟨(-2391450297601 : ℚ) / 1152921504606846976, (597862574429 : ℚ) / 288230376151711744⟩, ⟨(-398960697241 : ℚ) / 576460752303423488, (199480348617 : ℚ) / 288230376151711744⟩, ⟨(-629084367765 : ℚ) / 1152921504606846976, (314542183889 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state86, box86⟩

end ABCFlow.Leg7Tangent.Q0
