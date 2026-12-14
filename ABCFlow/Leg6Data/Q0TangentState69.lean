/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-713300375 : ℚ) / 288230376151711744, (178325087 : ℚ) / 72057594037927936⟩, ⟨(-431502619 : ℚ) / 1152921504606846976, (431502621 : ℚ) / 1152921504606846976⟩, ⟨(-256219949 : ℚ) / 576460752303423488, (32027493 : ℚ) / 72057594037927936⟩], ![⟨(-40059417261 : ℚ) / 576460752303423488, (80118834387 : ℚ) / 1152921504606846976⟩, ⟨(-7174234949 : ℚ) / 1152921504606846976, (7174234945 : ℚ) / 1152921504606846976⟩, ⟨(-8535646537 : ℚ) / 1152921504606846976, (4267823267 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state69, box69⟩

end ABCFlow.Leg6Tangent.Q0
