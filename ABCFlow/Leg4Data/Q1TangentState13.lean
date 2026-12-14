/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-206703 : ℚ) / 1152921504606846976, (103351 : ℚ) / 576460752303423488⟩, ⟨(-36735 : ℚ) / 288230376151711744, (146943 : ℚ) / 1152921504606846976⟩, ⟨(-86671 : ℚ) / 1152921504606846976, (86673 : ℚ) / 1152921504606846976⟩], ![⟨(-29760387 : ℚ) / 576460752303423488, (59520773 : ℚ) / 1152921504606846976⟩, ⟨(-42441263 : ℚ) / 1152921504606846976, (42441257 : ℚ) / 1152921504606846976⟩, ⟨(-25099609 : ℚ) / 1152921504606846976, (12549803 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state13, box13⟩

end ABCFlow.Leg4Tangent.Q1
