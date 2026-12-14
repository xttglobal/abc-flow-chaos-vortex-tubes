/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1235822817 : ℚ) / 1152921504606846976, (77239013 : ℚ) / 72057594037927936⟩, ⟨(-363434623 : ℚ) / 1152921504606846976, (363434641 : ℚ) / 1152921504606846976⟩, ⟨(-314360643 : ℚ) / 1152921504606846976, (314360641 : ℚ) / 1152921504606846976⟩], ![⟨(-37607850251 : ℚ) / 576460752303423488, (75215701943 : ℚ) / 1152921504606846976⟩, ⟨(-1289788977 : ℚ) / 288230376151711744, (5159155921 : ℚ) / 1152921504606846976⟩, ⟨(-3794952473 : ℚ) / 1152921504606846976, (3794952473 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state54, box54⟩

end ABCFlow.Leg7Tangent.Q2
