/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-13153121 : ℚ) / 576460752303423488, (26306219 : ℚ) / 1152921504606846976⟩, ⟨(-2345313 : ℚ) / 288230376151711744, (9381245 : ℚ) / 1152921504606846976⟩, ⟨(-1008859 : ℚ) / 288230376151711744, (2017719 : ℚ) / 576460752303423488⟩], ![⟨(-3816963681 : ℚ) / 1152921504606846976, (954240953 : ℚ) / 288230376151711744⟩, ⟨(-1053245117 : ℚ) / 1152921504606846976, (263311285 : ℚ) / 288230376151711744⟩, ⟨(-281537601 : ℚ) / 1152921504606846976, (281537601 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state37, box37⟩

end ABCFlow.Leg8Tangent.Q0
