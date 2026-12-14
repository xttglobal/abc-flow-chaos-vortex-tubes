/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-191409127 : ℚ) / 72057594037927936, (1531272959 : ℚ) / 576460752303423488⟩, ⟨(-167574481 : ℚ) / 576460752303423488, (167574479 : ℚ) / 576460752303423488⟩, ⟨(-372739683 : ℚ) / 1152921504606846976, (186369835 : ℚ) / 576460752303423488⟩], ![⟨(-87870204437 : ℚ) / 1152921504606846976, (87870204417 : ℚ) / 1152921504606846976⟩, ⟨(-5846928169 : ℚ) / 1152921504606846976, (2923464083 : ℚ) / 576460752303423488⟩, ⟨(-6524453609 : ℚ) / 1152921504606846976, (6524453603 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state67, box67⟩

end ABCFlow.Leg6Tangent.Q2
