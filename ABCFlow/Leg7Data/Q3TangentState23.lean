/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-293459 : ℚ) / 288230376151711744, (293459 : ℚ) / 288230376151711744⟩, ⟨(-59147 : ℚ) / 72057594037927936, (946347 : ℚ) / 1152921504606846976⟩, ⟨(-93237 : ℚ) / 576460752303423488, (46619 : ℚ) / 288230376151711744⟩], ![⟨(-32519509 : ℚ) / 144115188075855872, (130078039 : ℚ) / 576460752303423488⟩, ⟨(-104923047 : ℚ) / 576460752303423488, (209846101 : ℚ) / 1152921504606846976⟩, ⟨(-19485393 : ℚ) / 576460752303423488, (9742697 : ℚ) / 288230376151711744⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state23, box23⟩

end ABCFlow.Leg7Tangent.Q3
