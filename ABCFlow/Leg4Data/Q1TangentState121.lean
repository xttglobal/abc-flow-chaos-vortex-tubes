/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-267880849141 : ℚ) / 144115188075855872, (1071523397333 : ℚ) / 576460752303423488⟩, ⟨(-263571537441 : ℚ) / 288230376151711744, (263571537447 : ℚ) / 288230376151711744⟩, ⟨(-47694365957 : ℚ) / 144115188075855872, (190777463833 : ℚ) / 576460752303423488⟩], ![⟨(-14651190436605 : ℚ) / 1152921504606846976, (14651190434625 : ℚ) / 1152921504606846976⟩, ⟨(-1757798691735 : ℚ) / 288230376151711744, (1757798691735 : ℚ) / 288230376151711744⟩, ⟨(-625267631117 : ℚ) / 288230376151711744, (2501070524473 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state121, box121⟩

end ABCFlow.Leg4Tangent.Q1
