/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-46231367151 : ℚ) / 144115188075855872, (369850937107 : ℚ) / 1152921504606846976⟩, ⟨(-268459072047 : ℚ) / 1152921504606846976, (134229536029 : ℚ) / 576460752303423488⟩, ⟨(-22405375409 : ℚ) / 144115188075855872, (179243003263 : ℚ) / 1152921504606846976⟩], ![⟨(-2834004117239 : ℚ) / 1152921504606846976, (2834004117655 : ℚ) / 1152921504606846976⟩, ⟨(-893368678269 : ℚ) / 576460752303423488, (446684339135 : ℚ) / 288230376151711744⟩, ⟨(-563485488951 : ℚ) / 576460752303423488, (563485488955 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state107, box107⟩

end ABCFlow.N0ReturnTangent.Q0
