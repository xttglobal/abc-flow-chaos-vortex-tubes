/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-203829 : ℚ) / 576460752303423488, (50957 : ℚ) / 144115188075855872⟩, ⟨(-146815 : ℚ) / 576460752303423488, (293625 : ℚ) / 1152921504606846976⟩, ⟨(-105819 : ℚ) / 1152921504606846976, (52909 : ℚ) / 576460752303423488⟩], ![⟨(-47806917 : ℚ) / 576460752303423488, (95613833 : ℚ) / 1152921504606846976⟩, ⟨(-68964135 : ℚ) / 1152921504606846976, (68964137 : ℚ) / 1152921504606846976⟩, ⟨(-24775057 : ℚ) / 1152921504606846976, (12387529 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state16, box16⟩

end ABCFlow.N0ReturnTangent.Q2
