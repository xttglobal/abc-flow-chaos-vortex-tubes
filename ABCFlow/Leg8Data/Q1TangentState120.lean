/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1317624331091 : ℚ) / 576460752303423488, (2635248662255 : ℚ) / 1152921504606846976⟩, ⟨(-1193145466655 : ℚ) / 1152921504606846976, (298286366667 : ℚ) / 288230376151711744⟩, ⟨(-421831879471 : ℚ) / 1152921504606846976, (421831879481 : ℚ) / 1152921504606846976⟩], ![⟨(-15998929107461 : ℚ) / 1152921504606846976, (1999866138507 : ℚ) / 144115188075855872⟩, ⟨(-7094494019829 : ℚ) / 1152921504606846976, (7094494019847 : ℚ) / 1152921504606846976⟩, ⟨(-2468218866907 : ℚ) / 1152921504606846976, (2468218866927 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state120, box120⟩

end ABCFlow.Leg8Tangent.Q1
