/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-610772831 : ℚ) / 288230376151711744, (2443091225 : ℚ) / 1152921504606846976⟩, ⟨(-119799883 : ℚ) / 1152921504606846976, (14974985 : ℚ) / 144115188075855872⟩, ⟨(-109986745 : ℚ) / 1152921504606846976, (6874171 : ℚ) / 72057594037927936⟩], ![⟨(-18196765673 : ℚ) / 288230376151711744, (72787062673 : ℚ) / 1152921504606846976⟩, ⟨(-2759326911 : ℚ) / 1152921504606846976, (2759326909 : ℚ) / 1152921504606846976⟩, ⟨(-1265920697 : ℚ) / 576460752303423488, (632960347 : ℚ) / 288230376151711744⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state62, box62⟩

end ABCFlow.Leg6Tangent.Q2
