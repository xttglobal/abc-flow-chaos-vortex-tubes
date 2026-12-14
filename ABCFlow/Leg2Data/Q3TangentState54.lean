/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1080840367 : ℚ) / 1152921504606846976, (540420181 : ℚ) / 576460752303423488⟩, ⟨(-1334619 : ℚ) / 4503599627370496, (85415617 : ℚ) / 288230376151711744⟩, ⟨(-71728297 : ℚ) / 288230376151711744, (143456593 : ℚ) / 576460752303423488⟩], ![⟨(-69998101533 : ℚ) / 1152921504606846976, (34999050387 : ℚ) / 576460752303423488⟩, ⟨(-2389228595 : ℚ) / 576460752303423488, (149326787 : ℚ) / 36028797018963968⟩, ⟨(-879098541 : ℚ) / 288230376151711744, (3516394163 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state54, box54⟩

end ABCFlow.Leg2Tangent.Q3
