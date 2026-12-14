/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-51668819 : ℚ) / 1152921504606846976, (51668877 : ℚ) / 1152921504606846976⟩, ⟨(-13091489 : ℚ) / 1152921504606846976, (1636437 : ℚ) / 144115188075855872⟩, ⟨(-3842615 : ℚ) / 576460752303423488, (7685229 : ℚ) / 1152921504606846976⟩], ![⟨(-1934690877 : ℚ) / 288230376151711744, (7738763371 : ℚ) / 1152921504606846976⟩, ⟨(-1196516907 : ℚ) / 1152921504606846976, (1196516883 : ℚ) / 1152921504606846976⟩, ⟨(-410440687 : ℚ) / 1152921504606846976, (205220343 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state41, box41⟩

end ABCFlow.Leg3Tangent.Q3
