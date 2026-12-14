/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-5671276747 : ℚ) / 288230376151711744, (11342553413 : ℚ) / 576460752303423488⟩, ⟨(-23312743913 : ℚ) / 1152921504606846976, (11656371951 : ℚ) / 576460752303423488⟩, ⟨(-263461879 : ℚ) / 1152921504606846976, (263461877 : ℚ) / 1152921504606846976⟩], ![⟨(-192311018537 : ℚ) / 576460752303423488, (384622037085 : ℚ) / 1152921504606846976⟩, ⟨(-186276743713 : ℚ) / 576460752303423488, (11642296481 : ℚ) / 36028797018963968⟩, ⟨(-4082302683 : ℚ) / 1152921504606846976, (1020575671 : ℚ) / 288230376151711744⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state99, box99⟩

end ABCFlow.Leg6Tangent.Q3
