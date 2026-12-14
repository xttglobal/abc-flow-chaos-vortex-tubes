/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-127288063713 : ℚ) / 1152921504606846976, (31822015777 : ℚ) / 288230376151711744⟩, ⟨(-13947610947 : ℚ) / 288230376151711744, (6973805473 : ℚ) / 144115188075855872⟩, ⟨(-76452650653 : ℚ) / 1152921504606846976, (19113162661 : ℚ) / 288230376151711744⟩], ![⟨(-60708690279 : ℚ) / 72057594037927936, (485669522125 : ℚ) / 576460752303423488⟩, ⟨(-404465616991 : ℚ) / 1152921504606846976, (12639550531 : ℚ) / 36028797018963968⟩, ⟨(-553211570819 : ℚ) / 1152921504606846976, (553211570805 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state81, box81⟩

end ABCFlow.Leg8Tangent.Q2
