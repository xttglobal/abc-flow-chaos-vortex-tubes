/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-252477 : ℚ) / 72057594037927936, (1009903 : ℚ) / 288230376151711744⟩, ⟨(-2750481 : ℚ) / 1152921504606846976, (2750461 : ℚ) / 1152921504606846976⟩, ⟨(-170397 : ℚ) / 288230376151711744, (170397 : ℚ) / 288230376151711744⟩], ![⟨(-467882997 : ℚ) / 576460752303423488, (467883001 : ℚ) / 576460752303423488⟩, ⟨(-302017929 : ℚ) / 576460752303423488, (151008963 : ℚ) / 288230376151711744⟩, ⟨(-113091785 : ℚ) / 1152921504606846976, (56545893 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state30, box30⟩

end ABCFlow.Leg3Tangent.Q2
