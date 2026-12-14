/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-35877795 : ℚ) / 1152921504606846976, (8969435 : ℚ) / 288230376151711744⟩, ⟨(-10597847 : ℚ) / 1152921504606846976, (2649459 : ℚ) / 288230376151711744⟩, ⟨(-5368089 : ℚ) / 1152921504606846976, (671011 : ℚ) / 144115188075855872⟩], ![⟨(-5459055663 : ℚ) / 1152921504606846976, (2729527811 : ℚ) / 576460752303423488⟩, ⟨(-69969917 : ℚ) / 72057594037927936, (279879667 : ℚ) / 288230376151711744⟩, ⟨(-338423947 : ℚ) / 1152921504606846976, (338423949 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state39, box39⟩

end ABCFlow.Leg2Tangent.Q1
