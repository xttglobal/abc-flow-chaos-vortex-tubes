/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-256729196235 : ℚ) / 1152921504606846976, (128364597873 : ℚ) / 576460752303423488⟩, ⟨(-62320836847 : ℚ) / 1152921504606846976, (62320836829 : ℚ) / 1152921504606846976⟩, ⟨(-19777607255 : ℚ) / 576460752303423488, (19777607261 : ℚ) / 576460752303423488⟩], ![⟨(-300530124167 : ℚ) / 144115188075855872, (1202120497547 : ℚ) / 576460752303423488⟩, ⟨(-278009006815 : ℚ) / 576460752303423488, (556018013633 : ℚ) / 1152921504606846976⟩, ⟨(-352409578219 : ℚ) / 1152921504606846976, (176204789109 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state88, box88⟩

end ABCFlow.Leg3Tangent.Q0
