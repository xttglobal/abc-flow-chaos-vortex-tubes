/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-14769755853 : ℚ) / 36028797018963968, (7384877965 : ℚ) / 18014398509481984⟩, ⟨(-184345636795 : ℚ) / 1152921504606846976, (46086409195 : ℚ) / 288230376151711744⟩, ⟨(-19589282639 : ℚ) / 288230376151711744, (78357130559 : ℚ) / 1152921504606846976⟩], ![⟨(-1006972257629 : ℚ) / 288230376151711744, (4027889030381 : ℚ) / 1152921504606846976⟩, ⟨(-1356142299673 : ℚ) / 1152921504606846976, (42379446865 : ℚ) / 36028797018963968⟩, ⟨(-543616642317 : ℚ) / 1152921504606846976, (543616642317 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state103, box103⟩

end ABCFlow.Leg2Tangent.Q2
