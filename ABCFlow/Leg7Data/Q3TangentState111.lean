/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-489146112237 : ℚ) / 1152921504606846976, (489146111869 : ℚ) / 1152921504606846976⟩, ⟨(-488380311331 : ℚ) / 1152921504606846976, (244190155671 : ℚ) / 576460752303423488⟩, ⟨(-448783154853 : ℚ) / 1152921504606846976, (448783154857 : ℚ) / 1152921504606846976⟩], ![⟨(-3577645407583 : ℚ) / 1152921504606846976, (894411352223 : ℚ) / 288230376151711744⟩, ⟨(-3179884544531 : ℚ) / 1152921504606846976, (3179884544509 : ℚ) / 1152921504606846976⟩, ⟨(-1394212876999 : ℚ) / 576460752303423488, (2788425754039 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state111, box111⟩

end ABCFlow.Leg7Tangent.Q3
