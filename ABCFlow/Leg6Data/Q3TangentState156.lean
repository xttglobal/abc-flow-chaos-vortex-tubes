/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State156
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box156 : Fin 2 → JetChecker.Box := ![![⟨(-1034938242805 : ℚ) / 288230376151711744, (4139752967193 : ℚ) / 1152921504606846976⟩, ⟨(-40015454055 : ℚ) / 144115188075855872, (80030908111 : ℚ) / 288230376151711744⟩, ⟨(-212201884525 : ℚ) / 1152921504606846976, (212201884531 : ℚ) / 1152921504606846976⟩], ![⟨(-10613974765729 : ℚ) / 288230376151711744, (42455899062015 : ℚ) / 1152921504606846976⟩, ⟨(-1965880847127 : ℚ) / 1152921504606846976, (1965880847113 : ℚ) / 1152921504606846976⟩, ⟨(-1222967054407 : ℚ) / 1152921504606846976, (305741763601 : ℚ) / 288230376151711744⟩]]

def state156 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state156, box156⟩

end ABCFlow.Leg6Tangent.Q3
