/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-103686873189 : ℚ) / 144115188075855872, (414747493175 : ℚ) / 576460752303423488⟩, ⟨(-58725306643 : ℚ) / 576460752303423488, (117450613293 : ℚ) / 1152921504606846976⟩, ⟨(-79597885751 : ℚ) / 1152921504606846976, (79597885745 : ℚ) / 1152921504606846976⟩], ![⟨(-48206858229 : ℚ) / 9007199254740992, (192827432959 : ℚ) / 36028797018963968⟩, ⟨(-782307212665 : ℚ) / 1152921504606846976, (782307212661 : ℚ) / 1152921504606846976⟩, ⟨(-127166738175 : ℚ) / 288230376151711744, (508666952705 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state99, box99⟩

end ABCFlow.Leg8Tangent.Q3
