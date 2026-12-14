/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-63408045 : ℚ) / 1152921504606846976, (7925971 : ℚ) / 144115188075855872⟩, ⟨(-8894603 : ℚ) / 576460752303423488, (17789171 : ℚ) / 1152921504606846976⟩, ⟨(-4914003 : ℚ) / 576460752303423488, (9828005 : ℚ) / 1152921504606846976⟩], ![⟨(-8125321663 : ℚ) / 1152921504606846976, (8125321693 : ℚ) / 1152921504606846976⟩, ⟨(-1492205743 : ℚ) / 1152921504606846976, (93262859 : ℚ) / 72057594037927936⟩, ⟨(-500401323 : ℚ) / 1152921504606846976, (500401323 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state41, box41⟩

end ABCFlow.Leg7Tangent.Q1
