/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-118699648191 : ℚ) / 1152921504606846976, (59349823923 : ℚ) / 576460752303423488⟩, ⟨(-8622173063 : ℚ) / 288230376151711744, (34488692239 : ℚ) / 1152921504606846976⟩, ⟨(-352768159 : ℚ) / 1152921504606846976, (352768155 : ℚ) / 1152921504606846976⟩], ![⟨(-968001245155 : ℚ) / 576460752303423488, (1936002490231 : ℚ) / 1152921504606846976⟩, ⟨(-549132024297 : ℚ) / 1152921504606846976, (68641503031 : ℚ) / 144115188075855872⟩, ⟨(-1047533203 : ℚ) / 288230376151711744, (4190132809 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state108, box108⟩

end ABCFlow.Leg6Tangent.Q3
