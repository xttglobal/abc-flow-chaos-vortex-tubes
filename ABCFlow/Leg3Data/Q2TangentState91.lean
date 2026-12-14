/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-94670441069 : ℚ) / 288230376151711744, (378681761553 : ℚ) / 1152921504606846976⟩, ⟨(-31771501293 : ℚ) / 576460752303423488, (63543002581 : ℚ) / 1152921504606846976⟩, ⟨(-37201973879 : ℚ) / 1152921504606846976, (18600986941 : ℚ) / 576460752303423488⟩], ![⟨(-886192336743 : ℚ) / 288230376151711744, (3544769347265 : ℚ) / 1152921504606846976⟩, ⟨(-70790169733 : ℚ) / 144115188075855872, (283160678929 : ℚ) / 576460752303423488⟩, ⟨(-82534112129 : ℚ) / 288230376151711744, (330136448519 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state91, box91⟩

end ABCFlow.Leg3Tangent.Q2
