/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State184
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box184 : Fin 2 → JetChecker.Box := ![![⟨(-13475860866565 : ℚ) / 1152921504606846976, (1684482608155 : ℚ) / 144115188075855872⟩, ⟨(-2862018979455 : ℚ) / 1152921504606846976, (1431009489717 : ℚ) / 576460752303423488⟩, ⟨(-122946381919 : ℚ) / 72057594037927936, (983571055363 : ℚ) / 576460752303423488⟩], ![⟨(-37030037244495 : ℚ) / 576460752303423488, (37030037244351 : ℚ) / 576460752303423488⟩, ⟨(-3580549949303 : ℚ) / 288230376151711744, (14322199797207 : ℚ) / 1152921504606846976⟩, ⟨(-2421102500119 : ℚ) / 288230376151711744, (4842205000235 : ℚ) / 576460752303423488⟩]]

def state184 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state184, box184⟩

end ABCFlow.Leg6Tangent.Q3
