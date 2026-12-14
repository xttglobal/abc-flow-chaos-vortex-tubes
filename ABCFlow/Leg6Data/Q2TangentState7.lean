/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-32157 : ℚ) / 576460752303423488, (8039 : ℚ) / 144115188075855872⟩, ⟨(-64617 : ℚ) / 1152921504606846976, (8077 : ℚ) / 144115188075855872⟩, ⟨(-9079 : ℚ) / 288230376151711744, (9079 : ℚ) / 288230376151711744⟩], ![⟨(-75369 : ℚ) / 144115188075855872, (150739 : ℚ) / 288230376151711744⟩, ⟨(-37895 : ℚ) / 72057594037927936, (37895 : ℚ) / 72057594037927936⟩, ⟨(-346927 : ℚ) / 1152921504606846976, (173463 : ℚ) / 576460752303423488⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state7, box7⟩

end ABCFlow.Leg6Tangent.Q2
