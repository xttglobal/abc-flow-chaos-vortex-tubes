/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-362601 : ℚ) / 288230376151711744, (725201 : ℚ) / 576460752303423488⟩, ⟨(-420853 : ℚ) / 288230376151711744, (1683411 : ℚ) / 1152921504606846976⟩, ⟨(-495163 : ℚ) / 1152921504606846976, (495163 : ℚ) / 1152921504606846976⟩], ![⟨(-4170201 : ℚ) / 288230376151711744, (4170199 : ℚ) / 288230376151711744⟩, ⟨(-2388465 : ℚ) / 144115188075855872, (19107709 : ℚ) / 1152921504606846976⟩, ⟨(-98713 : ℚ) / 18014398509481984, (6317631 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state19, box19⟩

end ABCFlow.Leg6Tangent.Q0
