/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-22957278349 : ℚ) / 1152921504606846976, (11478639545 : ℚ) / 576460752303423488⟩, ⟨(-30685263767 : ℚ) / 1152921504606846976, (30685263767 : ℚ) / 1152921504606846976⟩, ⟨(-11723505069 : ℚ) / 576460752303423488, (11723505071 : ℚ) / 576460752303423488⟩], ![⟨(-59921600959 : ℚ) / 288230376151711744, (29960800475 : ℚ) / 144115188075855872⟩, ⟨(-259715045399 : ℚ) / 1152921504606846976, (259715045401 : ℚ) / 1152921504606846976⟩, ⟨(-49296494491 : ℚ) / 288230376151711744, (197185977961 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state73, box73⟩

end ABCFlow.Leg2Tangent.Q2
