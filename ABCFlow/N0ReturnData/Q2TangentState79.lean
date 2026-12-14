/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-5002735121 : ℚ) / 72057594037927936, (40021880593 : ℚ) / 576460752303423488⟩, ⟨(-38620163861 : ℚ) / 1152921504606846976, (38620163855 : ℚ) / 1152921504606846976⟩, ⟨(-59752382893 : ℚ) / 1152921504606846976, (59752382891 : ℚ) / 1152921504606846976⟩], ![⟨(-662271983339 : ℚ) / 1152921504606846976, (662271983617 : ℚ) / 1152921504606846976⟩, ⟨(-300395821619 : ℚ) / 1152921504606846976, (300395821619 : ℚ) / 1152921504606846976⟩, ⟨(-28960239049 : ℚ) / 72057594037927936, (231681912395 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state79, box79⟩

end ABCFlow.N0ReturnTangent.Q2
