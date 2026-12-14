/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-19352741 : ℚ) / 1152921504606846976, (19352737 : ℚ) / 1152921504606846976⟩, ⟨(-2811363 : ℚ) / 288230376151711744, (11245451 : ℚ) / 1152921504606846976⟩, ⟨(-7761575 : ℚ) / 1152921504606846976, (7761575 : ℚ) / 1152921504606846976⟩], ![⟨(-163924619 : ℚ) / 576460752303423488, (40981151 : ℚ) / 144115188075855872⟩, ⟨(-206205891 : ℚ) / 1152921504606846976, (206205879 : ℚ) / 1152921504606846976⟩, ⟨(-161945957 : ℚ) / 1152921504606846976, (161945955 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state27, box27⟩

end ABCFlow.Leg6Tangent.Q0
