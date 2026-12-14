/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-231844843053 : ℚ) / 576460752303423488, (463689685539 : ℚ) / 1152921504606846976⟩, ⟨(-56176240427 : ℚ) / 576460752303423488, (28088120215 : ℚ) / 288230376151711744⟩, ⟨(-34354728191 : ℚ) / 576460752303423488, (17177364095 : ℚ) / 288230376151711744⟩], ![⟨(-3689003112397 : ℚ) / 1152921504606846976, (1844501557217 : ℚ) / 576460752303423488⟩, ⟨(-858484399095 : ℚ) / 1152921504606846976, (429242199539 : ℚ) / 576460752303423488⟩, ⟨(-524306916405 : ℚ) / 1152921504606846976, (262153458209 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state89, box89⟩

end ABCFlow.Leg7Tangent.Q3
