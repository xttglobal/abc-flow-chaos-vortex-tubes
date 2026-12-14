/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-29632831247 : ℚ) / 288230376151711744, (118531326149 : ℚ) / 1152921504606846976⟩, ⟨(-34337058051 : ℚ) / 1152921504606846976, (34337058477 : ℚ) / 1152921504606846976⟩, ⟨(-352318531 : ℚ) / 1152921504606846976, (88079633 : ℚ) / 288230376151711744⟩], ![⟨(-1933285656897 : ℚ) / 1152921504606846976, (1933285657595 : ℚ) / 1152921504606846976⟩, ⟨(-546673338213 : ℚ) / 1152921504606846976, (546673338445 : ℚ) / 1152921504606846976⟩, ⟨(-2090284193 : ℚ) / 576460752303423488, (4180568387 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state108, box108⟩

end ABCFlow.Leg6Tangent.Q2
