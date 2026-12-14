/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-128861 : ℚ) / 72057594037927936, (515447 : ℚ) / 288230376151711744⟩, ⟨(-97367 : ℚ) / 72057594037927936, (1557895 : ℚ) / 1152921504606846976⟩, ⟨(-324407 : ℚ) / 1152921504606846976, (324407 : ℚ) / 1152921504606846976⟩], ![⟨(-543898177 : ℚ) / 1152921504606846976, (271949079 : ℚ) / 576460752303423488⟩, ⟨(-404573565 : ℚ) / 1152921504606846976, (404573539 : ℚ) / 1152921504606846976⟩, ⟨(-70603643 : ℚ) / 1152921504606846976, (70603643 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state27, box27⟩

end ABCFlow.Leg4Tangent.Q1
