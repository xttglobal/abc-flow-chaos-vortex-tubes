/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-31991779945 : ℚ) / 1152921504606846976, (7997945075 : ℚ) / 288230376151711744⟩, ⟨(-36207623441 : ℚ) / 1152921504606846976, (18103811729 : ℚ) / 576460752303423488⟩, ⟨(-7665425793 : ℚ) / 288230376151711744, (30661703167 : ℚ) / 1152921504606846976⟩], ![⟨(-291480901399 : ℚ) / 1152921504606846976, (36435112733 : ℚ) / 144115188075855872⟩, ⟨(-282443367753 : ℚ) / 1152921504606846976, (70610841939 : ℚ) / 288230376151711744⟩, ⟨(-237743432373 : ℚ) / 1152921504606846976, (237743432379 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state74, box74⟩

end ABCFlow.N0ReturnTangent.Q1
