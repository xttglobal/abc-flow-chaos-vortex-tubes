/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State176
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box176 : Fin 2 → JetChecker.Box := ![![⟨(-2704020900273 : ℚ) / 1152921504606846976, (2704020902403 : ℚ) / 1152921504606846976⟩, ⟨(-1152551884689 : ℚ) / 576460752303423488, (2305103769441 : ℚ) / 1152921504606846976⟩, ⟨(-2522797572541 : ℚ) / 1152921504606846976, (2522797572577 : ℚ) / 1152921504606846976⟩], ![⟨(-8985208984887 : ℚ) / 576460752303423488, (17970417969405 : ℚ) / 1152921504606846976⟩, ⟨(-5844166029551 : ℚ) / 576460752303423488, (1461041507387 : ℚ) / 144115188075855872⟩, ⟨(-6190550824085 : ℚ) / 576460752303423488, (12381101648165 : ℚ) / 1152921504606846976⟩]]

def state176 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state176, box176⟩

end ABCFlow.Leg6Tangent.Q0
