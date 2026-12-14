/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-28713 : ℚ) / 576460752303423488, (3589 : ℚ) / 72057594037927936⟩, ⟨(-57265 : ℚ) / 1152921504606846976, (28631 : ℚ) / 576460752303423488⟩, ⟨(-41255 : ℚ) / 1152921504606846976, (41255 : ℚ) / 1152921504606846976⟩], ![⟨(-1020017 : ℚ) / 72057594037927936, (16320275 : ℚ) / 1152921504606846976⟩, ⟨(-16359525 : ℚ) / 1152921504606846976, (16359525 : ℚ) / 1152921504606846976⟩, ⟨(-11809805 : ℚ) / 1152921504606846976, (5904903 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state8, box8⟩

end ABCFlow.Leg4Tangent.Q2
