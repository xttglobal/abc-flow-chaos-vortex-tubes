/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1277927389 : ℚ) / 1152921504606846976, (1277927375 : ℚ) / 1152921504606846976⟩, ⟨(-71067513 : ℚ) / 1152921504606846976, (17766877 : ℚ) / 288230376151711744⟩, ⟨(-36519563 : ℚ) / 576460752303423488, (73039121 : ℚ) / 1152921504606846976⟩], ![⟨(-19308609441 : ℚ) / 576460752303423488, (38617218795 : ℚ) / 1152921504606846976⟩, ⟨(-2065054157 : ℚ) / 1152921504606846976, (1032527083 : ℚ) / 576460752303423488⟩, ⟨(-270693183 : ℚ) / 144115188075855872, (541386367 : ℚ) / 288230376151711744⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state57, box57⟩

end ABCFlow.Leg6Tangent.Q1
