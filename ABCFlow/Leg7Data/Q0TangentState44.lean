/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-15329341 : ℚ) / 144115188075855872, (3832327 : ℚ) / 36028797018963968⟩, ⟨(-28370251 : ℚ) / 1152921504606846976, (14185109 : ℚ) / 576460752303423488⟩, ⟨(-19250629 : ℚ) / 1152921504606846976, (9625315 : ℚ) / 576460752303423488⟩], ![⟨(-13669428619 : ℚ) / 1152921504606846976, (6834714315 : ℚ) / 576460752303423488⟩, ⟨(-207776953 : ℚ) / 144115188075855872, (1662215627 : ℚ) / 1152921504606846976⟩, ⟨(-679968765 : ℚ) / 1152921504606846976, (679968765 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state44, box44⟩

end ABCFlow.Leg7Tangent.Q0
