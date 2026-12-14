/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-40108189 : ℚ) / 1152921504606846976, (40108181 : ℚ) / 1152921504606846976⟩, ⟨(-30696925 : ℚ) / 1152921504606846976, (7674229 : ℚ) / 288230376151711744⟩, ⟨(-24015251 : ℚ) / 1152921504606846976, (24015249 : ℚ) / 1152921504606846976⟩], ![⟨(-939393719 : ℚ) / 1152921504606846976, (117424215 : ℚ) / 144115188075855872⟩, ⟨(-404122471 : ℚ) / 576460752303423488, (808244937 : ℚ) / 1152921504606846976⟩, ⟨(-672519703 : ℚ) / 1152921504606846976, (336259851 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state32, box32⟩

end ABCFlow.Leg6Tangent.Q2
