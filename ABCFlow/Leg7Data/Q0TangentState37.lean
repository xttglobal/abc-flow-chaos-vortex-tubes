/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-25449939 : ℚ) / 1152921504606846976, (12724927 : ℚ) / 576460752303423488⟩, ⟨(-10063063 : ℚ) / 1152921504606846976, (10063023 : ℚ) / 1152921504606846976⟩, ⟨(-16011 : ℚ) / 4503599627370496, (4098817 : ℚ) / 1152921504606846976⟩], ![⟨(-3899395647 : ℚ) / 1152921504606846976, (1949697825 : ℚ) / 576460752303423488⟩, ⟨(-154751605 : ℚ) / 144115188075855872, (619006423 : ℚ) / 576460752303423488⟩, ⟨(-326387099 : ℚ) / 1152921504606846976, (81596775 : ℚ) / 288230376151711744⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state37, box37⟩

end ABCFlow.Leg7Tangent.Q0
