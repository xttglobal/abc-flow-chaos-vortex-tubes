/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1214013668755 : ℚ) / 576460752303423488, (2428027337131 : ℚ) / 1152921504606846976⟩, ⟨(-760423327399 : ℚ) / 1152921504606846976, (760423327423 : ℚ) / 1152921504606846976⟩, ⟨(-127094516961 : ℚ) / 576460752303423488, (254189033945 : ℚ) / 1152921504606846976⟩], ![⟨(-18205594072681 : ℚ) / 1152921504606846976, (9102797036953 : ℚ) / 576460752303423488⟩, ⟨(-698345832135 : ℚ) / 144115188075855872, (5586766657063 : ℚ) / 1152921504606846976⟩, ⟨(-1837609833359 : ℚ) / 1152921504606846976, (918804916673 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state122, box122⟩

end ABCFlow.Leg3Tangent.Q0
