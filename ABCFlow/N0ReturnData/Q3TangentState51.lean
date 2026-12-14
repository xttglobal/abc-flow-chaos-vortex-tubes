/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-558902455 : ℚ) / 1152921504606846976, (139725657 : ℚ) / 288230376151711744⟩, ⟨(-137371961 : ℚ) / 1152921504606846976, (137371973 : ℚ) / 1152921504606846976⟩, ⟨(-60035809 : ℚ) / 576460752303423488, (60035807 : ℚ) / 576460752303423488⟩], ![⟨(-42522084203 : ℚ) / 1152921504606846976, (21261041815 : ℚ) / 576460752303423488⟩, ⟨(-1275342137 : ℚ) / 576460752303423488, (2550684263 : ℚ) / 1152921504606846976⟩, ⟨(-1699147275 : ℚ) / 1152921504606846976, (424786819 : ℚ) / 288230376151711744⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state51, box51⟩

end ABCFlow.N0ReturnTangent.Q3
