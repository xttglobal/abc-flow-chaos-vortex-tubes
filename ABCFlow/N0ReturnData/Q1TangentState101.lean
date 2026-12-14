/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-9865405703 : ℚ) / 18014398509481984, (315692983265 : ℚ) / 576460752303423488⟩, ⟨(-76497394261 : ℚ) / 576460752303423488, (152994788539 : ℚ) / 1152921504606846976⟩, ⟨(-72035147957 : ℚ) / 1152921504606846976, (72035147951 : ℚ) / 1152921504606846976⟩], ![⟨(-2496555604001 : ℚ) / 576460752303423488, (4993111210093 : ℚ) / 1152921504606846976⟩, ⟨(-264298591493 : ℚ) / 288230376151711744, (132149295745 : ℚ) / 144115188075855872⟩, ⟨(-920079513 : ℚ) / 2251799813685248, (471080710663 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state101, box101⟩

end ABCFlow.N0ReturnTangent.Q1
