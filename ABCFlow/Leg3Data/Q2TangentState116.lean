/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-743170478519 : ℚ) / 1152921504606846976, (743170477619 : ℚ) / 1152921504606846976⟩, ⟨(-557695036939 : ℚ) / 1152921504606846976, (557695036935 : ℚ) / 1152921504606846976⟩, ⟨(-71196930757 : ℚ) / 288230376151711744, (35598465379 : ℚ) / 144115188075855872⟩], ![⟨(-2866615098865 : ℚ) / 576460752303423488, (1433307549459 : ℚ) / 288230376151711744⟩, ⟨(-4127491308175 : ℚ) / 1152921504606846976, (4127491308169 : ℚ) / 1152921504606846976⟩, ⟨(-2068114109917 : ℚ) / 1152921504606846976, (2068114109917 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state116, box116⟩

end ABCFlow.Leg3Tangent.Q2
