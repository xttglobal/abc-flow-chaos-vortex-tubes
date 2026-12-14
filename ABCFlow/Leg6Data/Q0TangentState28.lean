/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-11868355 : ℚ) / 576460752303423488, (11868353 : ℚ) / 576460752303423488⟩, ⟨(-13911143 : ℚ) / 1152921504606846976, (6955571 : ℚ) / 576460752303423488⟩, ⟨(-10724733 : ℚ) / 1152921504606846976, (10724733 : ℚ) / 1152921504606846976⟩], ![⟨(-213538493 : ℚ) / 576460752303423488, (53384619 : ℚ) / 144115188075855872⟩, ⟨(-69305537 : ℚ) / 288230376151711744, (277222137 : ℚ) / 1152921504606846976⟩, ⟨(-239243737 : ℚ) / 1152921504606846976, (119621867 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state28, box28⟩

end ABCFlow.Leg6Tangent.Q0
