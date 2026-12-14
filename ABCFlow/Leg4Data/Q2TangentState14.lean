/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-248319 : ℚ) / 1152921504606846976, (248319 : ℚ) / 1152921504606846976⟩, ⟨(-43265 : ℚ) / 288230376151711744, (86529 : ℚ) / 576460752303423488⟩, ⟨(-87487 : ℚ) / 1152921504606846976, (87485 : ℚ) / 1152921504606846976⟩], ![⟨(-2235339 : ℚ) / 36028797018963968, (71530851 : ℚ) / 1152921504606846976⟩, ⟨(-780909 : ℚ) / 18014398509481984, (780909 : ℚ) / 18014398509481984⟩, ⟨(-25315105 : ℚ) / 1152921504606846976, (25315107 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state14, box14⟩

end ABCFlow.Leg4Tangent.Q2
