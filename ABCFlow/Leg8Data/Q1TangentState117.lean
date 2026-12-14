/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1414747750749 : ℚ) / 1152921504606846976, (1414747750819 : ℚ) / 1152921504606846976⟩, ⟨(-249968849749 : ℚ) / 288230376151711744, (249968849751 : ℚ) / 288230376151711744⟩, ⟨(-212301172345 : ℚ) / 576460752303423488, (424602344701 : ℚ) / 1152921504606846976⟩], ![⟨(-8694655885737 : ℚ) / 1152921504606846976, (4347327943127 : ℚ) / 576460752303423488⟩, ⟨(-1489198154871 : ℚ) / 288230376151711744, (5956792619495 : ℚ) / 1152921504606846976⟩, ⟨(-1242764277841 : ℚ) / 576460752303423488, (310691069463 : ℚ) / 144115188075855872⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state117, box117⟩

end ABCFlow.Leg8Tangent.Q1
