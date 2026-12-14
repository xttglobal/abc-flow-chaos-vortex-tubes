/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-4331394833 : ℚ) / 1152921504606846976, (1082848695 : ℚ) / 288230376151711744⟩, ⟨(-688653729 : ℚ) / 288230376151711744, (86081717 : ℚ) / 36028797018963968⟩, ⟨(-1539372209 : ℚ) / 1152921504606846976, (1539372189 : ℚ) / 1152921504606846976⟩], ![⟨(-41940073695 : ℚ) / 576460752303423488, (41940073671 : ℚ) / 576460752303423488⟩, ⟨(-43948267869 : ℚ) / 1152921504606846976, (43948267863 : ℚ) / 1152921504606846976⟩, ⟨(-3072364441 : ℚ) / 144115188075855872, (12289457763 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state82, box82⟩

end ABCFlow.Leg6Tangent.Q0
