/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-1450719 : ℚ) / 1152921504606846976, (362679 : ℚ) / 288230376151711744⟩, ⟨(-1683337 : ℚ) / 1152921504606846976, (1683331 : ℚ) / 1152921504606846976⟩, ⟨(-495203 : ℚ) / 1152921504606846976, (495203 : ℚ) / 1152921504606846976⟩], ![⟨(-4171073 : ℚ) / 288230376151711744, (8342143 : ℚ) / 576460752303423488⟩, ⟨(-19106987 : ℚ) / 1152921504606846976, (19107009 : ℚ) / 1152921504606846976⟩, ⟨(-6318045 : ℚ) / 1152921504606846976, (1579511 : ℚ) / 288230376151711744⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state19, box19⟩

end ABCFlow.Leg6Tangent.Q1
