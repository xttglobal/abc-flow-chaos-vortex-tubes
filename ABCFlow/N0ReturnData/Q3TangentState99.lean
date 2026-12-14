/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-718337277911 : ℚ) / 1152921504606846976, (718337278945 : ℚ) / 1152921504606846976⟩, ⟨(-102136359787 : ℚ) / 1152921504606846976, (102136359793 : ℚ) / 1152921504606846976⟩, ⟨(-68851999229 : ℚ) / 1152921504606846976, (34425999615 : ℚ) / 576460752303423488⟩], ![⟨(-5732740828987 : ℚ) / 1152921504606846976, (2866370412863 : ℚ) / 576460752303423488⟩, ⟨(-45491395017 : ℚ) / 72057594037927936, (727862320269 : ℚ) / 1152921504606846976⟩, ⟨(-470369229539 : ℚ) / 1152921504606846976, (14699038423 : ℚ) / 36028797018963968⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state99, box99⟩

end ABCFlow.N0ReturnTangent.Q3
