/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1188351030291 : ℚ) / 576460752303423488, (74271939425 : ℚ) / 36028797018963968⟩, ⟨(-440373579367 : ℚ) / 576460752303423488, (440373579375 : ℚ) / 576460752303423488⟩, ⟨(-300500338951 : ℚ) / 1152921504606846976, (75125084741 : ℚ) / 288230376151711744⟩], ![⟨(-16764617207777 : ℚ) / 1152921504606846976, (4191154301919 : ℚ) / 288230376151711744⟩, ⟨(-6087759515743 : ℚ) / 1152921504606846976, (380484969735 : ℚ) / 72057594037927936⟩, ⟨(-2043975784927 : ℚ) / 1152921504606846976, (63874243279 : ℚ) / 36028797018963968⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state121, box121⟩

end ABCFlow.Leg2Tangent.Q2
