/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1731612801 : ℚ) / 576460752303423488, (216451477 : ℚ) / 72057594037927936⟩, ⟨(-1664971363 : ℚ) / 1152921504606846976, (416242839 : ℚ) / 288230376151711744⟩, ⟨(-1552413301 : ℚ) / 1152921504606846976, (776206651 : ℚ) / 576460752303423488⟩], ![⟨(-145803277655 : ℚ) / 1152921504606846976, (72901638947 : ℚ) / 576460752303423488⟩, ⟨(-18816570689 : ℚ) / 1152921504606846976, (18816570685 : ℚ) / 1152921504606846976⟩, ⟨(-17121835003 : ℚ) / 1152921504606846976, (4280458751 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state59, box59⟩

end ABCFlow.Leg3Tangent.Q2
