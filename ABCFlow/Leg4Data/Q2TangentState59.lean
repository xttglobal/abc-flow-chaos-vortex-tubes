/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-3315747387 : ℚ) / 1152921504606846976, (3315747493 : ℚ) / 1152921504606846976⟩, ⟨(-1537691053 : ℚ) / 1152921504606846976, (384422763 : ℚ) / 288230376151711744⟩, ⟨(-332540205 : ℚ) / 288230376151711744, (332540205 : ℚ) / 288230376151711744⟩], ![⟨(-152210532391 : ℚ) / 1152921504606846976, (152210532669 : ℚ) / 1152921504606846976⟩, ⟨(-16672776699 : ℚ) / 1152921504606846976, (16672776697 : ℚ) / 1152921504606846976⟩, ⟨(-14026542189 : ℚ) / 1152921504606846976, (3506635547 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state59, box59⟩

end ABCFlow.Leg4Tangent.Q2
