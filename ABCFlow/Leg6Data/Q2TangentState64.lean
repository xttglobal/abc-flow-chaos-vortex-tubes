/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-1437341067 : ℚ) / 576460752303423488, (718670505 : ℚ) / 288230376151711744⟩, ⟨(-47955511 : ℚ) / 288230376151711744, (23977755 : ℚ) / 144115188075855872⟩, ⟨(-85979567 : ℚ) / 576460752303423488, (42989781 : ℚ) / 288230376151711744⟩], ![⟨(-84630392027 : ℚ) / 1152921504606846976, (42315196003 : ℚ) / 576460752303423488⟩, ⟨(-1923498883 : ℚ) / 576460752303423488, (961749441 : ℚ) / 288230376151711744⟩, ⟨(-3467245047 : ℚ) / 1152921504606846976, (1733622521 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state64, box64⟩

end ABCFlow.Leg6Tangent.Q2
