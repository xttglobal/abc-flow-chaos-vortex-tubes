/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-8039178453 : ℚ) / 1152921504606846976, (2009794647 : ℚ) / 288230376151711744⟩, ⟨(-4728920635 : ℚ) / 1152921504606846976, (1182230159 : ℚ) / 288230376151711744⟩, ⟨(-1384283643 : ℚ) / 288230376151711744, (1384283643 : ℚ) / 288230376151711744⟩], ![⟨(-3536328973 : ℚ) / 18014398509481984, (113162527311 : ℚ) / 576460752303423488⟩, ⟨(-44256950279 : ℚ) / 1152921504606846976, (44256950279 : ℚ) / 1152921504606846976⟩, ⟨(-51133085737 : ℚ) / 1152921504606846976, (51133085737 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state63, box63⟩

end ABCFlow.Leg4Tangent.Q2
