/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-77367 : ℚ) / 576460752303423488, (154733 : ℚ) / 1152921504606846976⟩, ⟨(-218575 : ℚ) / 1152921504606846976, (218573 : ℚ) / 1152921504606846976⟩, ⟨(-18673 : ℚ) / 288230376151711744, (74693 : ℚ) / 1152921504606846976⟩], ![⟨(-1487301 : ℚ) / 1152921504606846976, (1487305 : ℚ) / 1152921504606846976⟩, ⟨(-1048115 : ℚ) / 576460752303423488, (524057 : ℚ) / 288230376151711744⟩, ⟨(-733087 : ℚ) / 1152921504606846976, (366543 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state11, box11⟩

end ABCFlow.Leg6Tangent.Q2
