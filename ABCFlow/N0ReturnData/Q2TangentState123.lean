/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3612156430095 : ℚ) / 1152921504606846976, (3612156428573 : ℚ) / 1152921504606846976⟩, ⟨(-228461059573 : ℚ) / 288230376151711744, (913844238293 : ℚ) / 1152921504606846976⟩, ⟨(-296753421255 : ℚ) / 1152921504606846976, (296753421249 : ℚ) / 1152921504606846976⟩], ![⟨(-11740865279129 : ℚ) / 576460752303423488, (11740865279431 : ℚ) / 576460752303423488⟩, ⟨(-2913526341153 : ℚ) / 576460752303423488, (728381585287 : ℚ) / 144115188075855872⟩, ⟨(-1862635156055 : ℚ) / 1152921504606846976, (931317578025 : ℚ) / 576460752303423488⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state123, box123⟩

end ABCFlow.N0ReturnTangent.Q2
