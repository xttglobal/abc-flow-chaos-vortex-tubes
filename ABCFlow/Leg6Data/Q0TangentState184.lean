/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State184
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box184 : Fin 2 → JetChecker.Box := ![![⟨(-13385466553947 : ℚ) / 1152921504606846976, (13385466557137 : ℚ) / 1152921504606846976⟩, ⟨(-2824610050579 : ℚ) / 1152921504606846976, (2824610050597 : ℚ) / 1152921504606846976⟩, ⟨(-1945606669805 : ℚ) / 1152921504606846976, (486401667459 : ℚ) / 288230376151711744⟩], ![⟨(-73264399684907 : ℚ) / 1152921504606846976, (73264399684353 : ℚ) / 1152921504606846976⟩, ⟨(-14069802931771 : ℚ) / 1152921504606846976, (7034901465885 : ℚ) / 576460752303423488⟩, ⟨(-9533604234029 : ℚ) / 1152921504606846976, (4766802117013 : ℚ) / 576460752303423488⟩]]

def state184 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state184, box184⟩

end ABCFlow.Leg6Tangent.Q0
