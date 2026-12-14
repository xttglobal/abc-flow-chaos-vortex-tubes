/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-176298492875 : ℚ) / 1152921504606846976, (176298492949 : ℚ) / 1152921504606846976⟩, ⟨(-33556583499 : ℚ) / 576460752303423488, (16778291749 : ℚ) / 288230376151711744⟩, ⟨(-34809876119 : ℚ) / 576460752303423488, (69619752241 : ℚ) / 1152921504606846976⟩], ![⟨(-190059642935 : ℚ) / 144115188075855872, (1520477143653 : ℚ) / 1152921504606846976⟩, ⟨(-548668082151 : ℚ) / 1152921504606846976, (548668082159 : ℚ) / 1152921504606846976⟩, ⟨(-284270871205 : ℚ) / 576460752303423488, (568541742401 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state85, box85⟩

end ABCFlow.Leg4Tangent.Q2
