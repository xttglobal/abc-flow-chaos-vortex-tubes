/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-2980742418165 : ℚ) / 576460752303423488, (5961484836505 : ℚ) / 1152921504606846976⟩, ⟨(-190692934873 : ℚ) / 288230376151711744, (381385869745 : ℚ) / 576460752303423488⟩, ⟨(-53291135511 : ℚ) / 288230376151711744, (213164542047 : ℚ) / 1152921504606846976⟩], ![⟨(-2537558410757 : ℚ) / 72057594037927936, (40600934572555 : ℚ) / 1152921504606846976⟩, ⟨(-5079139370065 : ℚ) / 1152921504606846976, (5079139370051 : ℚ) / 1152921504606846976⟩, ⟨(-697228033371 : ℚ) / 576460752303423488, (1394456066733 : ℚ) / 1152921504606846976⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state130, box130⟩

end ABCFlow.Leg4Tangent.Q2
