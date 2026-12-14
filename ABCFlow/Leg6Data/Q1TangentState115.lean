/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-187555336727 : ℚ) / 576460752303423488, (375110676127 : ℚ) / 1152921504606846976⟩, ⟨(-24605687595 : ℚ) / 1152921504606846976, (12302843895 : ℚ) / 576460752303423488⟩, ⟨(-1991288701 : ℚ) / 1152921504606846976, (1991288701 : ℚ) / 1152921504606846976⟩], ![⟨(-6078954237153 : ℚ) / 1152921504606846976, (759869279313 : ℚ) / 144115188075855872⟩, ⟨(-186748966989 : ℚ) / 576460752303423488, (373497933849 : ℚ) / 1152921504606846976⟩, ⟨(-7498593529 : ℚ) / 576460752303423488, (937324191 : ℚ) / 72057594037927936⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state115, box115⟩

end ABCFlow.Leg6Tangent.Q1
