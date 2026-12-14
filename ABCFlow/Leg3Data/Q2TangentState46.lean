/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-9531517 : ℚ) / 72057594037927936, (38125991 : ℚ) / 288230376151711744⟩, ⟨(-15520203 : ℚ) / 576460752303423488, (31040389 : ℚ) / 1152921504606846976⟩, ⟨(-24448999 : ℚ) / 1152921504606846976, (24448997 : ℚ) / 1152921504606846976⟩], ![⟨(-18119174559 : ℚ) / 1152921504606846976, (18119174597 : ℚ) / 1152921504606846976⟩, ⟨(-1449988803 : ℚ) / 1152921504606846976, (1449988797 : ℚ) / 1152921504606846976⟩, ⟨(-697623791 : ℚ) / 1152921504606846976, (43601487 : ℚ) / 72057594037927936⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state46, box46⟩

end ABCFlow.Leg3Tangent.Q2
