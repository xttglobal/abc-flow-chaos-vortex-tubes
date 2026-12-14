/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1842815737047 : ℚ) / 576460752303423488, (3685631472275 : ℚ) / 1152921504606846976⟩, ⟨(-656734117519 : ℚ) / 1152921504606846976, (164183529379 : ℚ) / 288230376151711744⟩, ⟨(-197412738549 : ℚ) / 1152921504606846976, (24676592319 : ℚ) / 144115188075855872⟩], ![⟨(-13843271482583 : ℚ) / 576460752303423488, (6921635741349 : ℚ) / 288230376151711744⟩, ⟨(-2417661365495 : ℚ) / 576460752303423488, (4835322730985 : ℚ) / 1152921504606846976⟩, ⟨(-178791034291 : ℚ) / 144115188075855872, (1430328274329 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state125, box125⟩

end ABCFlow.Leg3Tangent.Q2
