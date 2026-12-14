/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-33748355313 : ℚ) / 144115188075855872, (134993421095 : ℚ) / 576460752303423488⟩, ⟨(-134453281871 : ℚ) / 576460752303423488, (134453281857 : ℚ) / 576460752303423488⟩, ⟨(-240998326995 : ℚ) / 1152921504606846976, (240998327017 : ℚ) / 1152921504606846976⟩], ![⟨(-2323151751091 : ℚ) / 1152921504606846976, (2323151752237 : ℚ) / 1152921504606846976⟩, ⟨(-1020554034255 : ℚ) / 576460752303423488, (1020554034257 : ℚ) / 576460752303423488⟩, ⟨(-109181489297 : ℚ) / 72057594037927936, (436725957185 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state110, box110⟩

end ABCFlow.Leg3Tangent.Q0
