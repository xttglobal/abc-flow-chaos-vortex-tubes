/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-785066910895 : ℚ) / 1152921504606846976, (24533340851 : ℚ) / 36028797018963968⟩, ⟨(-23360912697 : ℚ) / 288230376151711744, (93443650777 : ℚ) / 1152921504606846976⟩, ⟨(-68691384921 : ℚ) / 1152921504606846976, (34345692465 : ℚ) / 576460752303423488⟩], ![⟨(-6641229280725 : ℚ) / 1152921504606846976, (6641229278851 : ℚ) / 1152921504606846976⟩, ⟨(-179733948347 : ℚ) / 288230376151711744, (718935793417 : ℚ) / 1152921504606846976⟩, ⟨(-128801119333 : ℚ) / 288230376151711744, (257602238655 : ℚ) / 576460752303423488⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state99, box99⟩

end ABCFlow.Leg4Tangent.Q0
