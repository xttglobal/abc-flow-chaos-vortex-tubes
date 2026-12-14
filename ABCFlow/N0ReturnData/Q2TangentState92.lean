/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-531528749393 : ℚ) / 1152921504606846976, (531528746213 : ℚ) / 1152921504606846976⟩, ⟨(-79427615759 : ℚ) / 1152921504606846976, (79427615759 : ℚ) / 1152921504606846976⟩, ⟨(-2975738575 : ℚ) / 72057594037927936, (2975738575 : ℚ) / 72057594037927936⟩], ![⟨(-2145433648485 : ℚ) / 576460752303423488, (4290867298161 : ℚ) / 1152921504606846976⟩, ⟨(-611524657719 : ℚ) / 1152921504606846976, (305762328857 : ℚ) / 576460752303423488⟩, ⟨(-45552852497 : ℚ) / 144115188075855872, (91105704995 : ℚ) / 288230376151711744⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state92, box92⟩

end ABCFlow.N0ReturnTangent.Q2
