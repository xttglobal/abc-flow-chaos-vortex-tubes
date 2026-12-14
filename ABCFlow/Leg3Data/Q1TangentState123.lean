/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1403111006027 : ℚ) / 576460752303423488, (2806222012923 : ℚ) / 1152921504606846976⟩, ⟨(-727335864343 : ℚ) / 1152921504606846976, (363667932185 : ℚ) / 576460752303423488⟩, ⟨(-236892003371 : ℚ) / 1152921504606846976, (118446001691 : ℚ) / 576460752303423488⟩], ![⟨(-1316361661645 : ℚ) / 72057594037927936, (5265446646829 : ℚ) / 288230376151711744⟩, ⟨(-5350482001513 : ℚ) / 1152921504606846976, (5350482001517 : ℚ) / 1152921504606846976⟩, ⟨(-857475766013 : ℚ) / 576460752303423488, (1714951532031 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state123, box123⟩

end ABCFlow.Leg3Tangent.Q1
