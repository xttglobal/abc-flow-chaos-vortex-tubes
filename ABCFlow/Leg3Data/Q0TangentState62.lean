/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-6526606085 : ℚ) / 1152921504606846976, (3263302751 : ℚ) / 576460752303423488⟩, ⟨(-3801598319 : ℚ) / 1152921504606846976, (1900799157 : ℚ) / 576460752303423488⟩, ⟨(-1114650439 : ℚ) / 288230376151711744, (4458601759 : ℚ) / 1152921504606846976⟩], ![⟨(-95147692927 : ℚ) / 576460752303423488, (95147693927 : ℚ) / 576460752303423488⟩, ⟨(-38433932289 : ℚ) / 1152921504606846976, (38433932297 : ℚ) / 1152921504606846976⟩, ⟨(-44430194841 : ℚ) / 1152921504606846976, (22215097421 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state62, box62⟩

end ABCFlow.Leg3Tangent.Q0
