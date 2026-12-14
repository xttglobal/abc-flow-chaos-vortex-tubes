/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-6279372863 : ℚ) / 576460752303423488, (3139685955 : ℚ) / 288230376151711744⟩, ⟨(-6670105185 : ℚ) / 576460752303423488, (13340210363 : ℚ) / 1152921504606846976⟩, ⟨(-704331173 : ℚ) / 72057594037927936, (11269298769 : ℚ) / 1152921504606846976⟩], ![⟨(-12631167969 : ℚ) / 72057594037927936, (101049344099 : ℚ) / 576460752303423488⟩, ⟨(-106790185091 : ℚ) / 1152921504606846976, (53395092547 : ℚ) / 576460752303423488⟩, ⟨(-44869178017 : ℚ) / 576460752303423488, (89738356037 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state66, box66⟩

end ABCFlow.N0ReturnTangent.Q2
