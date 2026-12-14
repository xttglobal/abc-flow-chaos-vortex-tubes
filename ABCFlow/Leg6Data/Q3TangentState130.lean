/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-515882136747 : ℚ) / 1152921504606846976, (128970533875 : ℚ) / 288230376151711744⟩, ⟨(-96927394319 : ℚ) / 1152921504606846976, (96927394317 : ℚ) / 1152921504606846976⟩, ⟨(-64663587329 : ℚ) / 1152921504606846976, (64663587329 : ℚ) / 1152921504606846976⟩], ![⟨(-7845101475479 : ℚ) / 1152921504606846976, (7845101475153 : ℚ) / 1152921504606846976⟩, ⟨(-797582030711 : ℚ) / 1152921504606846976, (797582030681 : ℚ) / 1152921504606846976⟩, ⟨(-12773310121 : ℚ) / 36028797018963968, (408745923869 : ℚ) / 1152921504606846976⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state130, box130⟩

end ABCFlow.Leg6Tangent.Q3
