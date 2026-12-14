/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-19207431 : ℚ) / 144115188075855872, (76829631 : ℚ) / 576460752303423488⟩, ⟨(-32181571 : ℚ) / 1152921504606846976, (32181559 : ℚ) / 1152921504606846976⟩, ⟨(-24484647 : ℚ) / 1152921504606846976, (12242323 : ℚ) / 576460752303423488⟩], ![⟨(-1936558297 : ℚ) / 144115188075855872, (3873116579 : ℚ) / 288230376151711744⟩, ⟨(-711079561 : ℚ) / 576460752303423488, (711079553 : ℚ) / 576460752303423488⟩, ⟨(-20416779 : ℚ) / 36028797018963968, (653336929 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state45, box45⟩

end ABCFlow.Leg8Tangent.Q2
