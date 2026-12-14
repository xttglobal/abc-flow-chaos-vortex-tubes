/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-6947896953 : ℚ) / 36028797018963968, (6947896905 : ℚ) / 36028797018963968⟩, ⟨(-90868402959 : ℚ) / 1152921504606846976, (90868402953 : ℚ) / 1152921504606846976⟩, ⟨(-92166796937 : ℚ) / 1152921504606846976, (23041699233 : ℚ) / 288230376151711744⟩], ![⟨(-443382815449 : ℚ) / 288230376151711744, (443382815471 : ℚ) / 288230376151711744⟩, ⟨(-692554688643 : ℚ) / 1152921504606846976, (346277344317 : ℚ) / 576460752303423488⟩, ⟨(-175392528823 : ℚ) / 288230376151711744, (175392528827 : ℚ) / 288230376151711744⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state84, box84⟩

end ABCFlow.Leg7Tangent.Q0
