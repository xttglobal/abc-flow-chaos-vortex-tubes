/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-731044015685 : ℚ) / 1152921504606846976, (182761004385 : ℚ) / 288230376151711744⟩, ⟨(-44707304295 : ℚ) / 576460752303423488, (44707304301 : ℚ) / 576460752303423488⟩, ⟨(-64715357269 : ℚ) / 1152921504606846976, (16178839315 : ℚ) / 288230376151711744⟩], ![⟨(-2927462138071 : ℚ) / 576460752303423488, (5854924278667 : ℚ) / 1152921504606846976⟩, ⟨(-656842273677 : ℚ) / 1152921504606846976, (164210568417 : ℚ) / 288230376151711744⟩, ⟨(-463821902011 : ℚ) / 1152921504606846976, (463821902019 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state97, box97⟩

end ABCFlow.N0ReturnTangent.Q1
