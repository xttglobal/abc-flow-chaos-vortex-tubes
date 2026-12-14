/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State153
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box153 : Fin 2 → JetChecker.Box := ![![⟨(-3250788318207 : ℚ) / 1152921504606846976, (812697081587 : ℚ) / 288230376151711744⟩, ⟨(-300359288481 : ℚ) / 1152921504606846976, (300359288551 : ℚ) / 1152921504606846976⟩, ⟨(-150146656983 : ℚ) / 1152921504606846976, (75073328495 : ℚ) / 576460752303423488⟩], ![⟨(-16763210122357 : ℚ) / 576460752303423488, (2095401265205 : ℚ) / 72057594037927936⟩, ⟨(-237063926093 : ℚ) / 144115188075855872, (1896511408741 : ℚ) / 1152921504606846976⟩, ⟨(-112400179433 : ℚ) / 144115188075855872, (224800358865 : ℚ) / 288230376151711744⟩]]

def state153 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state153, box153⟩

end ABCFlow.Leg6Tangent.Q0
