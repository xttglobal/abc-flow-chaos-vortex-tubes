/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-2421914807 : ℚ) / 1152921504606846976, (605478681 : ℚ) / 288230376151711744⟩, ⟨(-321815857 : ℚ) / 576460752303423488, (643631717 : ℚ) / 1152921504606846976⟩, ⟨(-672211967 : ℚ) / 1152921504606846976, (168052989 : ℚ) / 288230376151711744⟩], ![⟨(-64855073189 : ℚ) / 1152921504606846976, (64855073087 : ℚ) / 1152921504606846976⟩, ⟨(-5181402941 : ℚ) / 576460752303423488, (10362805879 : ℚ) / 1152921504606846976⟩, ⟨(-10856075121 : ℚ) / 1152921504606846976, (10856075119 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state72, box72⟩

end ABCFlow.Leg6Tangent.Q0
