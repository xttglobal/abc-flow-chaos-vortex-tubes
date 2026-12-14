/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-192353 : ℚ) / 1152921504606846976, (192353 : ℚ) / 1152921504606846976⟩, ⟨(-70753 : ℚ) / 288230376151711744, (283011 : ℚ) / 1152921504606846976⟩, ⟨(-45355 : ℚ) / 576460752303423488, (90709 : ℚ) / 1152921504606846976⟩], ![⟨(-1874213 : ℚ) / 1152921504606846976, (937107 : ℚ) / 576460752303423488⟩, ⟨(-1372733 : ℚ) / 576460752303423488, (2745461 : ℚ) / 1152921504606846976⟩, ⟨(-455109 : ℚ) / 576460752303423488, (455109 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state12, box12⟩

end ABCFlow.Leg6Tangent.Q0
