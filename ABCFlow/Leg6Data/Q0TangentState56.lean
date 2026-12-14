/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1103881225 : ℚ) / 1152921504606846976, (1103881175 : ℚ) / 1152921504606846976⟩, ⟨(-35428271 : ℚ) / 576460752303423488, (35428271 : ℚ) / 576460752303423488⟩, ⟨(-80745689 : ℚ) / 1152921504606846976, (40372841 : ℚ) / 576460752303423488⟩], ![⟨(-33403085127 : ℚ) / 1152921504606846976, (16701542533 : ℚ) / 576460752303423488⟩, ⟨(-2096128971 : ℚ) / 1152921504606846976, (1048064483 : ℚ) / 576460752303423488⟩, ⟨(-1218135863 : ℚ) / 576460752303423488, (2436271719 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state56, box56⟩

end ABCFlow.Leg6Tangent.Q0
