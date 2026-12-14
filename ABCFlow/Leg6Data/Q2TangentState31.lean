/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-17864679 : ℚ) / 576460752303423488, (8932337 : ℚ) / 288230376151711744⟩, ⟨(-12613747 : ℚ) / 576460752303423488, (25227485 : ℚ) / 1152921504606846976⟩, ⟨(-20981111 : ℚ) / 1152921504606846976, (5245277 : ℚ) / 288230376151711744⟩], ![⟨(-789413905 : ℚ) / 1152921504606846976, (789413907 : ℚ) / 1152921504606846976⟩, ⟨(-633509643 : ℚ) / 1152921504606846976, (316754819 : ℚ) / 576460752303423488⟩, ⟨(-140877631 : ℚ) / 288230376151711744, (563510523 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state31, box31⟩

end ABCFlow.Leg6Tangent.Q2
