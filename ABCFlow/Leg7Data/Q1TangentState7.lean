/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-14443 : ℚ) / 288230376151711744, (57771 : ℚ) / 1152921504606846976⟩, ⟨(-55053 : ℚ) / 1152921504606846976, (13763 : ℚ) / 288230376151711744⟩, ⟨(-5989 : ℚ) / 144115188075855872, (47911 : ℚ) / 1152921504606846976⟩], ![⟨(-3244331 : ℚ) / 288230376151711744, (6488661 : ℚ) / 576460752303423488⟩, ⟨(-12425931 : ℚ) / 1152921504606846976, (6212965 : ℚ) / 576460752303423488⟩, ⟨(-10829289 : ℚ) / 1152921504606846976, (10829289 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state7, box7⟩

end ABCFlow.Leg7Tangent.Q1
