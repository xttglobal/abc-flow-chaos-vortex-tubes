/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-460040485835 : ℚ) / 1152921504606846976, (460040486003 : ℚ) / 1152921504606846976⟩, ⟨(-2521495127 : ℚ) / 36028797018963968, (80687844063 : ℚ) / 1152921504606846976⟩, ⟨(-761026249 : ℚ) / 18014398509481984, (24352839969 : ℚ) / 576460752303423488⟩], ![⟨(-3934757818491 : ℚ) / 1152921504606846976, (3934757818877 : ℚ) / 1152921504606846976⟩, ⟨(-164215698953 : ℚ) / 288230376151711744, (328431397911 : ℚ) / 576460752303423488⟩, ⟨(-197585611441 : ℚ) / 576460752303423488, (197585611437 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state92, box92⟩

end ABCFlow.Leg4Tangent.Q2
