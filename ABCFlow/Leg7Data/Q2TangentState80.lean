/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-113617965875 : ℚ) / 1152921504606846976, (113617966957 : ℚ) / 1152921504606846976⟩, ⟨(-55757734095 : ℚ) / 1152921504606846976, (6969716763 : ℚ) / 144115188075855872⟩, ⟨(-42289584449 : ℚ) / 576460752303423488, (21144792225 : ℚ) / 288230376151711744⟩], ![⟨(-230319981167 : ℚ) / 288230376151711744, (460639962901 : ℚ) / 576460752303423488⟩, ⟨(-427247100609 : ℚ) / 1152921504606846976, (213623550305 : ℚ) / 576460752303423488⟩, ⟨(-646138398139 : ℚ) / 1152921504606846976, (646138398163 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state80, box80⟩

end ABCFlow.Leg7Tangent.Q2
