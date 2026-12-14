/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-433151118185 : ℚ) / 288230376151711744, (1732604471521 : ℚ) / 1152921504606846976⟩, ⟨(-1172131084237 : ℚ) / 1152921504606846976, (1172131084201 : ℚ) / 1152921504606846976⟩, ⟨(-536484982649 : ℚ) / 1152921504606846976, (536484982625 : ℚ) / 1152921504606846976⟩], ![⟨(-11212443739445 : ℚ) / 1152921504606846976, (11212443739479 : ℚ) / 1152921504606846976⟩, ⟨(-229859283083 : ℚ) / 36028797018963968, (7355497058691 : ℚ) / 1152921504606846976⟩, ⟨(-1654202508095 : ℚ) / 576460752303423488, (3308405016227 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state118, box118⟩

end ABCFlow.Leg7Tangent.Q0
