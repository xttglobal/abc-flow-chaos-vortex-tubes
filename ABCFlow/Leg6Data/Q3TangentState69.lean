/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-2859750775 : ℚ) / 1152921504606846976, (2859750559 : ℚ) / 1152921504606846976⟩, ⟨(-108474891 : ℚ) / 288230376151711744, (433899565 : ℚ) / 1152921504606846976⟩, ⟨(-515851055 : ℚ) / 1152921504606846976, (515851055 : ℚ) / 1152921504606846976⟩], ![⟨(-40113912693 : ℚ) / 576460752303423488, (80227825445 : ℚ) / 1152921504606846976⟩, ⟨(-7213243865 : ℚ) / 1152921504606846976, (901655483 : ℚ) / 144115188075855872⟩, ⟨(-1074112297 : ℚ) / 144115188075855872, (1074112297 : ℚ) / 144115188075855872⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state69, box69⟩

end ABCFlow.Leg6Tangent.Q3
