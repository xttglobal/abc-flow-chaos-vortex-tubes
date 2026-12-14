/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-96169 : ℚ) / 576460752303423488, (96167 : ℚ) / 576460752303423488⟩, ⟨(-35375 : ℚ) / 144115188075855872, (283005 : ℚ) / 1152921504606846976⟩, ⟨(-22677 : ℚ) / 288230376151711744, (45353 : ℚ) / 576460752303423488⟩], ![⟨(-234259 : ℚ) / 144115188075855872, (937037 : ℚ) / 576460752303423488⟩, ⟨(-2745455 : ℚ) / 1152921504606846976, (171591 : ℚ) / 72057594037927936⟩, ⟨(-113777 : ℚ) / 144115188075855872, (113777 : ℚ) / 144115188075855872⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state12, box12⟩

end ABCFlow.Leg6Tangent.Q3
