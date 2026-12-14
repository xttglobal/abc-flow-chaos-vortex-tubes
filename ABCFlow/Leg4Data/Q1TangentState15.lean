/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-72451 : ℚ) / 288230376151711744, (289803 : ℚ) / 1152921504606846976⟩, ⟨(-203009 : ℚ) / 1152921504606846976, (101507 : ℚ) / 576460752303423488⟩, ⟨(-10837 : ℚ) / 144115188075855872, (86699 : ℚ) / 1152921504606846976⟩], ![⟨(-41726837 : ℚ) / 576460752303423488, (41726837 : ℚ) / 576460752303423488⟩, ⟨(-58574705 : ℚ) / 1152921504606846976, (29287349 : ℚ) / 576460752303423488⟩, ⟨(-3127477 : ℚ) / 144115188075855872, (25019813 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state15, box15⟩

end ABCFlow.Leg4Tangent.Q1
