/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-837406785 : ℚ) / 144115188075855872, (1674813567 : ℚ) / 288230376151711744⟩, ⟨(-7815970339 : ℚ) / 1152921504606846976, (976996301 : ℚ) / 144115188075855872⟩, ⟨(-617299049 : ℚ) / 1152921504606846976, (617299043 : ℚ) / 1152921504606846976⟩], ![⟨(-61965296461 : ℚ) / 576460752303423488, (123930592813 : ℚ) / 1152921504606846976⟩, ⟨(-7809163143 : ℚ) / 72057594037927936, (124946610241 : ℚ) / 1152921504606846976⟩, ⟨(-9912550965 : ℚ) / 1152921504606846976, (9912550971 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state90, box90⟩

end ABCFlow.Leg6Tangent.Q1
