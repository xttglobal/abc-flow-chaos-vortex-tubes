/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-201082152443 : ℚ) / 576460752303423488, (201082151443 : ℚ) / 576460752303423488⟩, ⟨(-9990203985 : ℚ) / 144115188075855872, (79921631863 : ℚ) / 1152921504606846976⟩, ⟨(-48987835363 : ℚ) / 1152921504606846976, (48987835373 : ℚ) / 1152921504606846976⟩], ![⟨(-3434049115137 : ℚ) / 1152921504606846976, (429256139265 : ℚ) / 144115188075855872⟩, ⟨(-81202436873 : ℚ) / 144115188075855872, (324809747511 : ℚ) / 576460752303423488⟩, ⟨(-397295408231 : ℚ) / 1152921504606846976, (198647704101 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state91, box91⟩

end ABCFlow.Leg4Tangent.Q0
