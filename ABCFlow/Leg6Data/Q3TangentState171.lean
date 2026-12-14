/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State171
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box171 : Fin 2 → JetChecker.Box := ![![⟨(-1668414536565 : ℚ) / 1152921504606846976, (417103633841 : ℚ) / 288230376151711744⟩, ⟨(-299010813647 : ℚ) / 288230376151711744, (1196043254599 : ℚ) / 1152921504606846976⟩, ⟨(-1144422044095 : ℚ) / 1152921504606846976, (1144422044109 : ℚ) / 1152921504606846976⟩], ![⟨(-3706618284607 : ℚ) / 288230376151711744, (3706618284539 : ℚ) / 288230376151711744⟩, ⟨(-3172886347579 : ℚ) / 576460752303423488, (6345772695141 : ℚ) / 1152921504606846976⟩, ⟨(-1411984963725 : ℚ) / 288230376151711744, (2823969927449 : ℚ) / 576460752303423488⟩]]

def state171 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state171, box171⟩

end ABCFlow.Leg6Tangent.Q3
