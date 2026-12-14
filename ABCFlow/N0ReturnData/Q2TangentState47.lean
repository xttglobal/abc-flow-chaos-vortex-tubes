/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-222282577 : ℚ) / 1152921504606846976, (222282193 : ℚ) / 1152921504606846976⟩, ⟨(-11523801 : ℚ) / 288230376151711744, (23047595 : ℚ) / 576460752303423488⟩, ⟨(-37606879 : ℚ) / 1152921504606846976, (18803439 : ℚ) / 576460752303423488⟩], ![⟨(-5396302715 : ℚ) / 288230376151711744, (10792605501 : ℚ) / 576460752303423488⟩, ⟨(-1589719519 : ℚ) / 1152921504606846976, (1589719523 : ℚ) / 1152921504606846976⟩, ⟨(-411700723 : ℚ) / 576460752303423488, (102925181 : ℚ) / 144115188075855872⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state47, box47⟩

end ABCFlow.N0ReturnTangent.Q2
