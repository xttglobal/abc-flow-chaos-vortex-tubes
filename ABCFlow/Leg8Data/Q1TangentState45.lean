/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-38399781 : ℚ) / 288230376151711744, (153599147 : ℚ) / 1152921504606846976⟩, ⟨(-2009921 : ℚ) / 72057594037927936, (8039683 : ℚ) / 288230376151711744⟩, ⟨(-764767 : ℚ) / 36028797018963968, (24472545 : ℚ) / 1152921504606846976⟩], ![⟨(-1935698067 : ℚ) / 144115188075855872, (15485584687 : ℚ) / 1152921504606846976⟩, ⟨(-709943353 : ℚ) / 576460752303423488, (177485839 : ℚ) / 144115188075855872⟩, ⟨(-326186781 : ℚ) / 576460752303423488, (652373561 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state45, box45⟩

end ABCFlow.Leg8Tangent.Q1
