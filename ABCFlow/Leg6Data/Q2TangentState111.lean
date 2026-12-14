/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-99878093597 : ℚ) / 576460752303423488, (199756189171 : ℚ) / 1152921504606846976⟩, ⟨(-29309297493 : ℚ) / 1152921504606846976, (7327324463 : ℚ) / 288230376151711744⟩, ⟨(-159242475 : ℚ) / 288230376151711744, (159242475 : ℚ) / 288230376151711744⟩], ![⟨(-3249955062183 : ℚ) / 1152921504606846976, (3249955063365 : ℚ) / 1152921504606846976⟩, ⟨(-463543686143 : ℚ) / 1152921504606846976, (463543686337 : ℚ) / 1152921504606846976⟩, ⟨(-6063235961 : ℚ) / 1152921504606846976, (3031617981 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state111, box111⟩

end ABCFlow.Leg6Tangent.Q2
