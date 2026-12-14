/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-150520735 : ℚ) / 288230376151711744, (602082461 : ℚ) / 1152921504606846976⟩, ⟨(-148693083 : ℚ) / 1152921504606846976, (148693073 : ℚ) / 1152921504606846976⟩, ⟨(-130169967 : ℚ) / 1152921504606846976, (65084983 : ℚ) / 576460752303423488⟩], ![⟨(-5359416445 : ℚ) / 144115188075855872, (42875331407 : ℚ) / 1152921504606846976⟩, ⟨(-654464783 : ℚ) / 288230376151711744, (163616195 : ℚ) / 72057594037927936⟩, ⟨(-54619515 : ℚ) / 36028797018963968, (1747824481 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state51, box51⟩

end ABCFlow.Leg8Tangent.Q2
