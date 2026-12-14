/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-48367 : ℚ) / 576460752303423488, (96735 : ℚ) / 1152921504606846976⟩, ⟨(-89851 : ℚ) / 1152921504606846976, (44923 : ℚ) / 576460752303423488⟩, ⟨(-8313 : ℚ) / 144115188075855872, (33253 : ℚ) / 576460752303423488⟩], ![⟨(-21903669 : ℚ) / 1152921504606846976, (21903667 : ℚ) / 1152921504606846976⟩, ⟨(-5105841 : ℚ) / 288230376151711744, (10211683 : ℚ) / 576460752303423488⟩, ⟨(-15147359 : ℚ) / 1152921504606846976, (473355 : ℚ) / 36028797018963968⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state9, box9⟩

end ABCFlow.Leg7Tangent.Q0
