/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State161
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box161 : Fin 2 → JetChecker.Box := ![![⟨(-973878593605 : ℚ) / 288230376151711744, (3895514386139 : ℚ) / 1152921504606846976⟩, ⟨(-119237021741 : ℚ) / 288230376151711744, (119237021755 : ℚ) / 288230376151711744⟩, ⟨(-142211627415 : ℚ) / 576460752303423488, (35552906853 : ℚ) / 144115188075855872⟩], ![⟨(-19606944586915 : ℚ) / 576460752303423488, (39213889180921 : ℚ) / 1152921504606846976⟩, ⟨(-2694559259871 : ℚ) / 1152921504606846976, (1347279629953 : ℚ) / 576460752303423488⟩, ⟨(-1474771687153 : ℚ) / 1152921504606846976, (1474771687153 : ℚ) / 1152921504606846976⟩]]

def state161 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state161, box161⟩

end ABCFlow.Leg6Tangent.Q2
