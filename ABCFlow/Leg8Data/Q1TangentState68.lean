/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-7852845019 : ℚ) / 576460752303423488, (7852845081 : ℚ) / 576460752303423488⟩, ⟨(-9931441895 : ℚ) / 576460752303423488, (19862883791 : ℚ) / 1152921504606846976⟩, ⟨(-2263972181 : ℚ) / 144115188075855872, (2263972181 : ℚ) / 144115188075855872⟩], ![⟨(-12516588217 : ℚ) / 72057594037927936, (100132706159 : ℚ) / 576460752303423488⟩, ⟨(-36551951933 : ℚ) / 288230376151711744, (146207807735 : ℚ) / 1152921504606846976⟩, ⟨(-132511641199 : ℚ) / 1152921504606846976, (132511641203 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state68, box68⟩

end ABCFlow.Leg8Tangent.Q1
