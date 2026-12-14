/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-700911 : ℚ) / 576460752303423488, (700907 : ℚ) / 576460752303423488⟩, ⟨(-1122769 : ℚ) / 1152921504606846976, (1122759 : ℚ) / 1152921504606846976⟩, ⟨(-213785 : ℚ) / 1152921504606846976, (26723 : ℚ) / 144115188075855872⟩], ![⟨(-39387339 : ℚ) / 144115188075855872, (78774679 : ℚ) / 288230376151711744⟩, ⟨(-252054343 : ℚ) / 1152921504606846976, (252054345 : ℚ) / 1152921504606846976⟩, ⟨(-21881279 : ℚ) / 576460752303423488, (43762559 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state24, box24⟩

end ABCFlow.N0ReturnTangent.Q2
