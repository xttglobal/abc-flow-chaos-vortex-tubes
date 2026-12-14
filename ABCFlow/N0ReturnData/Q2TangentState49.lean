/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-348982777 : ℚ) / 1152921504606846976, (174491125 : ℚ) / 576460752303423488⟩, ⟨(-76366009 : ℚ) / 1152921504606846976, (76365997 : ℚ) / 1152921504606846976⟩, ⟨(-65385661 : ℚ) / 1152921504606846976, (16346415 : ℚ) / 288230376151711744⟩], ![⟨(-15140621785 : ℚ) / 576460752303423488, (30281243763 : ℚ) / 1152921504606846976⟩, ⟨(-479769547 : ℚ) / 288230376151711744, (1919078191 : ℚ) / 1152921504606846976⟩, ⟨(-282670329 : ℚ) / 288230376151711744, (565340659 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state49, box49⟩

end ABCFlow.N0ReturnTangent.Q2
