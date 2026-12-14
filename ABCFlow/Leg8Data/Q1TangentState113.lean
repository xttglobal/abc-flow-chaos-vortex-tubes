/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-518525860517 : ℚ) / 1152921504606846976, (518525860601 : ℚ) / 1152921504606846976⟩, ⟨(-20443050321 : ℚ) / 36028797018963968, (654177610273 : ℚ) / 1152921504606846976⟩, ⟨(-121047971023 : ℚ) / 288230376151711744, (60523985513 : ℚ) / 144115188075855872⟩], ![⟨(-1692130106501 : ℚ) / 576460752303423488, (846065053393 : ℚ) / 288230376151711744⟩, ⟨(-3936707158645 : ℚ) / 1152921504606846976, (3936707158635 : ℚ) / 1152921504606846976⟩, ⟨(-2837037142241 : ℚ) / 1152921504606846976, (2837037142265 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state113, box113⟩

end ABCFlow.Leg8Tangent.Q1
