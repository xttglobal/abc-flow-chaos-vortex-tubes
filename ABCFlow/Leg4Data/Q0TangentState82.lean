/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-104015560499 : ℚ) / 1152921504606846976, (812621561 : ℚ) / 9007199254740992⟩, ⟨(-2738591939 : ℚ) / 72057594037927936, (10954367753 : ℚ) / 288230376151711744⟩, ⟨(-17070421493 : ℚ) / 288230376151711744, (68281685983 : ℚ) / 1152921504606846976⟩], ![⟨(-902329544625 : ℚ) / 1152921504606846976, (902329544289 : ℚ) / 1152921504606846976⟩, ⟨(-22359628751 : ℚ) / 72057594037927936, (357754060027 : ℚ) / 1152921504606846976⟩, ⟨(-17384446531 : ℚ) / 36028797018963968, (556302288953 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state82, box82⟩

end ABCFlow.Leg4Tangent.Q0
