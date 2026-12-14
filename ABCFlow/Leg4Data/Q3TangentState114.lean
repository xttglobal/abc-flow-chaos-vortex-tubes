/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-438120737459 : ℚ) / 1152921504606846976, (438120735799 : ℚ) / 1152921504606846976⟩, ⟨(-536877719165 : ℚ) / 1152921504606846976, (536877719171 : ℚ) / 1152921504606846976⟩, ⟨(-423599010913 : ℚ) / 1152921504606846976, (423599010911 : ℚ) / 1152921504606846976⟩], ![⟨(-3294085916273 : ℚ) / 1152921504606846976, (1647042958667 : ℚ) / 576460752303423488⟩, ⟨(-3649856157051 : ℚ) / 1152921504606846976, (3649856157057 : ℚ) / 1152921504606846976⟩, ⟨(-349078565275 : ℚ) / 144115188075855872, (2792628522193 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state114, box114⟩

end ABCFlow.Leg4Tangent.Q3
