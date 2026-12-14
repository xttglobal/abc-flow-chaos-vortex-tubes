/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-534089756893 : ℚ) / 1152921504606846976, (534089754017 : ℚ) / 1152921504606846976⟩, ⟨(-52551685891 : ℚ) / 288230376151711744, (210206743571 : ℚ) / 1152921504606846976⟩, ⟨(-89609344331 : ℚ) / 1152921504606846976, (44804672165 : ℚ) / 576460752303423488⟩], ![⟨(-4196301042615 : ℚ) / 1152921504606846976, (1049075260923 : ℚ) / 288230376151711744⟩, ⟨(-713664825589 : ℚ) / 576460752303423488, (713664825587 : ℚ) / 576460752303423488⟩, ⟨(-286951886057 : ℚ) / 576460752303423488, (573903772113 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state103, box103⟩

end ABCFlow.N0ReturnTangent.Q2
