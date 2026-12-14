/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-16549472953 : ℚ) / 1152921504606846976, (16549468291 : ℚ) / 1152921504606846976⟩, ⟨(-7872414791 : ℚ) / 576460752303423488, (123006481 : ℚ) / 9007199254740992⟩, ⟨(-6949681549 : ℚ) / 576460752303423488, (1737420387 : ℚ) / 144115188075855872⟩], ![⟨(-137464329831 : ℚ) / 576460752303423488, (17183041259 : ℚ) / 72057594037927936⟩, ⟨(-125837928683 : ℚ) / 1152921504606846976, (125837928687 : ℚ) / 1152921504606846976⟩, ⟨(-27640284489 : ℚ) / 288230376151711744, (110561137961 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state66, box66⟩

end ABCFlow.Leg7Tangent.Q1
