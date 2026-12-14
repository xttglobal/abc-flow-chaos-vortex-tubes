/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State186
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box186 : Fin 2 → JetChecker.Box := ![![⟨(-1101152190541 : ℚ) / 72057594037927936, (17618435046981 : ℚ) / 1152921504606846976⟩, ⟨(-685070838063 : ℚ) / 288230376151711744, (2740283352229 : ℚ) / 1152921504606846976⟩, ⟨(-901401945585 : ℚ) / 576460752303423488, (1802803891191 : ℚ) / 1152921504606846976⟩], ![⟨(-96504839741061 : ℚ) / 1152921504606846976, (96504839740699 : ℚ) / 1152921504606846976⟩, ⟨(-6845735230121 : ℚ) / 576460752303423488, (13691470460239 : ℚ) / 1152921504606846976⟩, ⟨(-8866345655671 : ℚ) / 1152921504606846976, (8866345655665 : ℚ) / 1152921504606846976⟩]]

def state186 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state186, box186⟩

end ABCFlow.Leg6Tangent.Q3
