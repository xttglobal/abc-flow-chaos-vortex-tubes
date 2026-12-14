/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-850587 : ℚ) / 576460752303423488, (425291 : ℚ) / 288230376151711744⟩, ⟨(-1343571 : ℚ) / 1152921504606846976, (1343559 : ℚ) / 1152921504606846976⟩, ⟨(-259753 : ℚ) / 1152921504606846976, (32469 : ℚ) / 144115188075855872⟩], ![⟨(-94517565 : ℚ) / 288230376151711744, (47258783 : ℚ) / 144115188075855872⟩, ⟨(-297367789 : ℚ) / 1152921504606846976, (148683895 : ℚ) / 576460752303423488⟩, ⟨(-25611987 : ℚ) / 576460752303423488, (51223975 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state25, box25⟩

end ABCFlow.N0ReturnTangent.Q2
