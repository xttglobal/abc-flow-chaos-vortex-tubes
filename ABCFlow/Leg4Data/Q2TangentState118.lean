/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-276881442211 : ℚ) / 288230376151711744, (69220360557 : ℚ) / 72057594037927936⟩, ⟨(-100442448295 : ℚ) / 144115188075855872, (803539586357 : ℚ) / 1152921504606846976⟩, ⟨(-365508895745 : ℚ) / 1152921504606846976, (365508895749 : ℚ) / 1152921504606846976⟩], ![⟨(-7721021988741 : ℚ) / 1152921504606846976, (7721021988899 : ℚ) / 1152921504606846976⟩, ⟨(-5382468509163 : ℚ) / 1152921504606846976, (2691234254577 : ℚ) / 576460752303423488⟩, ⟨(-2402102553337 : ℚ) / 1152921504606846976, (2402102553315 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state118, box118⟩

end ABCFlow.Leg4Tangent.Q2
