/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-402431094637 : ℚ) / 576460752303423488, (25151943349 : ℚ) / 36028797018963968⟩, ⟨(-33609666183 : ℚ) / 1152921504606846976, (33609666179 : ℚ) / 1152921504606846976⟩, ⟨(-6083913131 : ℚ) / 288230376151711744, (24335652523 : ℚ) / 1152921504606846976⟩], ![⟨(-6396266266769 : ℚ) / 576460752303423488, (1599066566623 : ℚ) / 144115188075855872⟩, ⟨(-85999800265 : ℚ) / 288230376151711744, (21499950065 : ℚ) / 72057594037927936⟩, ⟨(-159574452241 : ℚ) / 1152921504606846976, (9973403265 : ℚ) / 72057594037927936⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state123, box123⟩

end ABCFlow.Leg6Tangent.Q3
