/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-6423453575 : ℚ) / 288230376151711744, (25693815867 : ℚ) / 1152921504606846976⟩, ⟨(-5105980067 : ℚ) / 144115188075855872, (20423920275 : ℚ) / 576460752303423488⟩, ⟨(-32209623469 : ℚ) / 1152921504606846976, (32209623471 : ℚ) / 1152921504606846976⟩], ![⟨(-271685472115 : ℚ) / 1152921504606846976, (271685473741 : ℚ) / 1152921504606846976⟩, ⟨(-157597545021 : ℚ) / 576460752303423488, (315195090059 : ℚ) / 1152921504606846976⟩, ⟨(-246954276919 : ℚ) / 1152921504606846976, (246954276927 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state72, box72⟩

end ABCFlow.Leg7Tangent.Q2
