/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9482969 : ℚ) / 1152921504606846976, (1185373 : ℚ) / 144115188075855872⟩, ⟨(-1253713 : ℚ) / 288230376151711744, (2507433 : ℚ) / 576460752303423488⟩, ⟨(-1556895 : ℚ) / 1152921504606846976, (1556895 : ℚ) / 1152921504606846976⟩], ![⟨(-26891387 : ℚ) / 18014398509481984, (1721048789 : ℚ) / 1152921504606846976⟩, ⟨(-809936811 : ℚ) / 1152921504606846976, (404968413 : ℚ) / 576460752303423488⟩, ⟨(-172396825 : ℚ) / 1152921504606846976, (172396825 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state33, box33⟩

end ABCFlow.N0ReturnTangent.Q1
