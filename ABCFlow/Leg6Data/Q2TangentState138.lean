/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State138
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box138 : Fin 2 → JetChecker.Box := ![![⟨(-241369026285 : ℚ) / 576460752303423488, (482738054753 : ℚ) / 1152921504606846976⟩, ⟨(-144283912593 : ℚ) / 1152921504606846976, (36070978201 : ℚ) / 288230376151711744⟩, ⟨(-84084680645 : ℚ) / 576460752303423488, (168169361283 : ℚ) / 1152921504606846976⟩], ![⟨(-5744817382597 : ℚ) / 1152921504606846976, (5744817383913 : ℚ) / 1152921504606846976⟩, ⟨(-267998233817 : ℚ) / 288230376151711744, (535996467693 : ℚ) / 576460752303423488⟩, ⟨(-264461426225 : ℚ) / 288230376151711744, (1057845704899 : ℚ) / 1152921504606846976⟩]]

def state138 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state138, box138⟩

end ABCFlow.Leg6Tangent.Q2
