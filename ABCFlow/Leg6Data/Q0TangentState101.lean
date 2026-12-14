/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-34407814719 : ℚ) / 1152921504606846976, (34407814899 : ℚ) / 1152921504606846976⟩, ⟨(-7551163383 : ℚ) / 288230376151711744, (30204653851 : ℚ) / 1152921504606846976⟩, ⟨(-252790063 : ℚ) / 1152921504606846976, (126395031 : ℚ) / 576460752303423488⟩], ![⟨(-35837028083 : ℚ) / 72057594037927936, (17918514039 : ℚ) / 36028797018963968⟩, ⟨(-241199865331 : ℚ) / 576460752303423488, (241199865329 : ℚ) / 576460752303423488⟩, ⟨(-1893497479 : ℚ) / 576460752303423488, (946748739 : ℚ) / 288230376151711744⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state101, box101⟩

end ABCFlow.Leg6Tangent.Q0
