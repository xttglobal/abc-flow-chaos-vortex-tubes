/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-9730867 : ℚ) / 288230376151711744, (38923381 : ℚ) / 1152921504606846976⟩, ⟨(-10527921 : ℚ) / 1152921504606846976, (2631975 : ℚ) / 288230376151711744⟩, ⟨(-1435857 : ℚ) / 288230376151711744, (5743427 : ℚ) / 1152921504606846976⟩], ![⟨(-6474675825 : ℚ) / 1152921504606846976, (6474675785 : ℚ) / 1152921504606846976⟩, ⟨(-1143776047 : ℚ) / 1152921504606846976, (1143776039 : ℚ) / 1152921504606846976⟩, ⟨(-365841547 : ℚ) / 1152921504606846976, (91460387 : ℚ) / 288230376151711744⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state40, box40⟩

end ABCFlow.Leg4Tangent.Q0
