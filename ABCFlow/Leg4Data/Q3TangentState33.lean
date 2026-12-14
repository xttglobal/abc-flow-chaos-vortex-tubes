/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-7693489 : ℚ) / 1152921504606846976, (7693447 : ℚ) / 1152921504606846976⟩, ⟨(-2034235 : ℚ) / 576460752303423488, (4068427 : ℚ) / 1152921504606846976⟩, ⟨(-1260823 : ℚ) / 1152921504606846976, (315205 : ℚ) / 288230376151711744⟩], ![⟨(-1712297561 : ℚ) / 1152921504606846976, (1712297593 : ℚ) / 1152921504606846976⟩, ⟨(-806332263 : ℚ) / 1152921504606846976, (50395767 : ℚ) / 72057594037927936⟩, ⟨(-21420781 : ℚ) / 144115188075855872, (21420781 : ℚ) / 144115188075855872⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state33, box33⟩

end ABCFlow.Leg4Tangent.Q3
