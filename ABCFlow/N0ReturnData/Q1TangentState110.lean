/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-336712453465 : ℚ) / 1152921504606846976, (168356227013 : ℚ) / 576460752303423488⟩, ⟨(-345628867009 : ℚ) / 1152921504606846976, (345628867029 : ℚ) / 1152921504606846976⟩, ⟨(-78061528583 : ℚ) / 288230376151711744, (312246114311 : ℚ) / 1152921504606846976⟩], ![⟨(-2496396613815 : ℚ) / 1152921504606846976, (2496396614579 : ℚ) / 1152921504606846976⟩, ⟨(-2271266950747 : ℚ) / 1152921504606846976, (2271266950731 : ℚ) / 1152921504606846976⟩, ⟨(-981097201711 : ℚ) / 576460752303423488, (1962194403443 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state110, box110⟩

end ABCFlow.N0ReturnTangent.Q1
