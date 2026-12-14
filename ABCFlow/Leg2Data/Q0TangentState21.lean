/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-190435 : ℚ) / 288230376151711744, (761747 : ℚ) / 1152921504606846976⟩, ⟨(-618485 : ℚ) / 1152921504606846976, (38655 : ℚ) / 72057594037927936⟩, ⟨(-31783 : ℚ) / 288230376151711744, (31783 : ℚ) / 288230376151711744⟩], ![⟨(-23503683 : ℚ) / 144115188075855872, (188029469 : ℚ) / 1152921504606846976⟩, ⟨(-152839391 : ℚ) / 1152921504606846976, (4776231 : ℚ) / 36028797018963968⟩, ⟨(-7432179 : ℚ) / 288230376151711744, (29728715 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state21, box21⟩

end ABCFlow.Leg2Tangent.Q0
