/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-380769 : ℚ) / 1152921504606846976, (11899 : ℚ) / 36028797018963968⟩, ⟨(-133227 : ℚ) / 576460752303423488, (266451 : ℚ) / 1152921504606846976⟩, ⟨(-113905 : ℚ) / 1152921504606846976, (56951 : ℚ) / 576460752303423488⟩], ![⟨(-41991105 : ℚ) / 576460752303423488, (10497777 : ℚ) / 144115188075855872⟩, ⟨(-58889867 : ℚ) / 1152921504606846976, (58889871 : ℚ) / 1152921504606846976⟩, ⟨(-25188521 : ℚ) / 1152921504606846976, (6297131 : ℚ) / 288230376151711744⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state15, box15⟩

end ABCFlow.Leg8Tangent.Q0
