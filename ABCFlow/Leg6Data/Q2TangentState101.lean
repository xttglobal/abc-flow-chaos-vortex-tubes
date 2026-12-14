/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-34479010823 : ℚ) / 1152921504606846976, (34479011081 : ℚ) / 1152921504606846976⟩, ⟨(-7588861239 : ℚ) / 288230376151711744, (15177722667 : ℚ) / 576460752303423488⟩, ⟨(-253695721 : ℚ) / 1152921504606846976, (253695717 : ℚ) / 1152921504606846976⟩], ![⟨(-287278952329 : ℚ) / 576460752303423488, (143639476209 : ℚ) / 288230376151711744⟩, ⟨(-242435032327 : ℚ) / 576460752303423488, (484870064859 : ℚ) / 1152921504606846976⟩, ⟨(-1901271375 : ℚ) / 576460752303423488, (3802542749 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state101, box101⟩

end ABCFlow.Leg6Tangent.Q2
