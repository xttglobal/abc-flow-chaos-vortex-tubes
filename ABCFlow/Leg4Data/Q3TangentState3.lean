/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-2271 : ℚ) / 144115188075855872, (18169 : ℚ) / 1152921504606846976⟩, ⟨(-8223 : ℚ) / 576460752303423488, (16445 : ℚ) / 1152921504606846976⟩, ⟨(-1857 : ℚ) / 144115188075855872, (14855 : ℚ) / 1152921504606846976⟩], ![⟨(-2483889 : ℚ) / 576460752303423488, (2483889 : ℚ) / 576460752303423488⟩, ⟨(-2255593 : ℚ) / 576460752303423488, (2255593 : ℚ) / 576460752303423488⟩, ⟨(-509565 : ℚ) / 144115188075855872, (4076521 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state3, box3⟩

end ABCFlow.Leg4Tangent.Q3
