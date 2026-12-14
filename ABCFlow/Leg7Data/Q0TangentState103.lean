/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-52332808717 : ℚ) / 72057594037927936, (418662467553 : ℚ) / 576460752303423488⟩, ⟨(-257702039265 : ℚ) / 1152921504606846976, (8053188727 : ℚ) / 36028797018963968⟩, ⟨(-109217003969 : ℚ) / 1152921504606846976, (27304250991 : ℚ) / 288230376151711744⟩], ![⟨(-3234049594185 : ℚ) / 576460752303423488, (3234049594319 : ℚ) / 576460752303423488⟩, ⟨(-433801946049 : ℚ) / 288230376151711744, (1735207784177 : ℚ) / 1152921504606846976⟩, ⟨(-86691728321 : ℚ) / 144115188075855872, (43345864161 : ℚ) / 72057594037927936⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state103, box103⟩

end ABCFlow.Leg7Tangent.Q0
