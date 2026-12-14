/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-173457 : ℚ) / 1152921504606846976, (86727 : ℚ) / 576460752303423488⟩, ⟨(-137037 : ℚ) / 1152921504606846976, (137043 : ℚ) / 1152921504606846976⟩, ⟨(-49433 : ℚ) / 576460752303423488, (6179 : ℚ) / 72057594037927936⟩], ![⟨(-38137991 : ℚ) / 1152921504606846976, (38137991 : ℚ) / 1152921504606846976⟩, ⟨(-15123875 : ℚ) / 576460752303423488, (3780969 : ℚ) / 144115188075855872⟩, ⟨(-21887769 : ℚ) / 1152921504606846976, (10943883 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state11, box11⟩

end ABCFlow.Leg8Tangent.Q3
