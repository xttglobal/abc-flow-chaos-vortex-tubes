/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-635235955147 : ℚ) / 1152921504606846976, (317617976725 : ℚ) / 576460752303423488⟩, ⟨(-26059558973 : ℚ) / 1152921504606846976, (26059558969 : ℚ) / 1152921504606846976⟩, ⟨(-7474501589 : ℚ) / 1152921504606846976, (7474501587 : ℚ) / 1152921504606846976⟩], ![⟨(-2555019907803 : ℚ) / 288230376151711744, (5110039815383 : ℚ) / 576460752303423488⟩, ⟨(-168793136531 : ℚ) / 576460752303423488, (337586273037 : ℚ) / 1152921504606846976⟩, ⟨(-25391950735 : ℚ) / 576460752303423488, (25391950735 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state119, box119⟩

end ABCFlow.Leg6Tangent.Q3
