/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-125633 : ℚ) / 4503599627370496, (16081079 : ℚ) / 576460752303423488⟩, ⟨(-11605327 : ℚ) / 1152921504606846976, (725335 : ℚ) / 72057594037927936⟩, ⟨(-5107041 : ℚ) / 1152921504606846976, (5107039 : ℚ) / 1152921504606846976⟩], ![⟨(-1179530869 : ℚ) / 288230376151711744, (4718123591 : ℚ) / 1152921504606846976⟩, ⟨(-327756381 : ℚ) / 288230376151711744, (81939097 : ℚ) / 72057594037927936⟩, ⟨(-22878131 : ℚ) / 72057594037927936, (366050095 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state38, box38⟩

end ABCFlow.Leg7Tangent.Q2
