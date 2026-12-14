/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-57425 : ℚ) / 1152921504606846976, (57427 : ℚ) / 1152921504606846976⟩, ⟨(-28633 : ℚ) / 576460752303423488, (28631 : ℚ) / 576460752303423488⟩, ⟨(-20627 : ℚ) / 576460752303423488, (20627 : ℚ) / 576460752303423488⟩], ![⟨(-16319517 : ℚ) / 1152921504606846976, (16319517 : ℚ) / 1152921504606846976⟩, ⟨(-16359377 : ℚ) / 1152921504606846976, (1022461 : ℚ) / 72057594037927936⟩, ⟨(-5904431 : ℚ) / 576460752303423488, (369027 : ℚ) / 36028797018963968⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state8, box8⟩

end ABCFlow.Leg4Tangent.Q3
