/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State188
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box188 : Fin 2 → JetChecker.Box := ![![⟨(-5630353166313 : ℚ) / 288230376151711744, (11260706331569 : ℚ) / 576460752303423488⟩, ⟨(-1318764911413 : ℚ) / 576460752303423488, (2637529822803 : ℚ) / 1152921504606846976⟩, ⟨(-392973734349 : ℚ) / 288230376151711744, (785947468707 : ℚ) / 576460752303423488⟩], ![⟨(-3849816116345 : ℚ) / 36028797018963968, (123194115722583 : ℚ) / 1152921504606846976⟩, ⟨(-6577244027711 : ℚ) / 576460752303423488, (6577244027709 : ℚ) / 576460752303423488⟩, ⟨(-964780835827 : ℚ) / 144115188075855872, (7718246686611 : ℚ) / 1152921504606846976⟩]]

def state188 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state188, box188⟩

end ABCFlow.Leg6Tangent.Q3
