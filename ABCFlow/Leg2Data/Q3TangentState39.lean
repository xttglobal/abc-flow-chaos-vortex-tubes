/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-35894183 : ℚ) / 1152921504606846976, (35894181 : ℚ) / 1152921504606846976⟩, ⟨(-10620319 : ℚ) / 1152921504606846976, (5310161 : ℚ) / 576460752303423488⟩, ⟨(-5374279 : ℚ) / 1152921504606846976, (671785 : ℚ) / 144115188075855872⟩], ![⟨(-682806413 : ℚ) / 144115188075855872, (5462451233 : ℚ) / 1152921504606846976⟩, ⟨(-561523489 : ℚ) / 576460752303423488, (1123046967 : ℚ) / 1152921504606846976⟩, ⟨(-339365915 : ℚ) / 1152921504606846976, (339365915 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state39, box39⟩

end ABCFlow.Leg2Tangent.Q3
