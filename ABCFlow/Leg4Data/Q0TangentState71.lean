/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-1925389739 : ℚ) / 144115188075855872, (15403116885 : ℚ) / 1152921504606846976⟩, ⟨(-1534997463 : ℚ) / 72057594037927936, (6139989849 : ℚ) / 288230376151711744⟩, ⟨(-10270778123 : ℚ) / 576460752303423488, (10270778125 : ℚ) / 576460752303423488⟩], ![⟨(-205900244347 : ℚ) / 1152921504606846976, (205900243877 : ℚ) / 1152921504606846976⟩, ⟨(-202656399229 : ℚ) / 1152921504606846976, (202656399223 : ℚ) / 1152921504606846976⟩, ⟨(-168394651467 : ℚ) / 1152921504606846976, (84197325729 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state71, box71⟩

end ABCFlow.Leg4Tangent.Q0
