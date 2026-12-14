/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-7509619 : ℚ) / 144115188075855872, (60076961 : ℚ) / 1152921504606846976⟩, ⟨(-14115119 : ℚ) / 1152921504606846976, (14115113 : ℚ) / 1152921504606846976⟩, ⟨(-8879729 : ℚ) / 1152921504606846976, (8879729 : ℚ) / 1152921504606846976⟩], ![⟨(-2288007331 : ℚ) / 288230376151711744, (9152029345 : ℚ) / 1152921504606846976⟩, ⟨(-76105481 : ℚ) / 72057594037927936, (608843845 : ℚ) / 576460752303423488⟩, ⟨(-443187901 : ℚ) / 1152921504606846976, (110796975 : ℚ) / 288230376151711744⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state42, box42⟩

end ABCFlow.Leg4Tangent.Q2
