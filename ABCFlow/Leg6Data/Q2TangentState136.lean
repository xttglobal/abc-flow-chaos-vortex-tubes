/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State136
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box136 : Fin 2 → JetChecker.Box := ![![⟨(-105041530281 : ℚ) / 288230376151711744, (420166123439 : ℚ) / 1152921504606846976⟩, ⟨(-37150923179 : ℚ) / 288230376151711744, (74301846497 : ℚ) / 576460752303423488⟩, ⟨(-63893166909 : ℚ) / 576460752303423488, (127786333813 : ℚ) / 1152921504606846976⟩], ![⟨(-1339306709567 : ℚ) / 288230376151711744, (5357226839659 : ℚ) / 1152921504606846976⟩, ⟨(-1150885523221 : ℚ) / 1152921504606846976, (1150885523375 : ℚ) / 1152921504606846976⟩, ⟨(-100481764929 : ℚ) / 144115188075855872, (100481764929 : ℚ) / 144115188075855872⟩]]

def state136 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state136, box136⟩

end ABCFlow.Leg6Tangent.Q2
