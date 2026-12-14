/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-189538643375 : ℚ) / 576460752303423488, (189538643427 : ℚ) / 576460752303423488⟩, ⟨(-18449273 : ℚ) / 70368744177664, (37784111103 : ℚ) / 144115188075855872⟩, ⟨(-240374048673 : ℚ) / 1152921504606846976, (60093512169 : ℚ) / 288230376151711744⟩], ![⟨(-3046660170111 : ℚ) / 1152921504606846976, (1523330085175 : ℚ) / 576460752303423488⟩, ⟨(-8222085953 : ℚ) / 4503599627370496, (1052427001995 : ℚ) / 576460752303423488⟩, ⟨(-198040547845 : ℚ) / 144115188075855872, (792162191373 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state110, box110⟩

end ABCFlow.Leg4Tangent.Q2
