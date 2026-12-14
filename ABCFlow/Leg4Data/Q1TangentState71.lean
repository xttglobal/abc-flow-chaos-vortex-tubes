/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-15111717 : ℚ) / 1125899906842624, (15474399915 : ℚ) / 1152921504606846976⟩, ⟨(-3083519061 : ℚ) / 144115188075855872, (3083519063 : ℚ) / 144115188075855872⟩, ⟨(-10319652991 : ℚ) / 576460752303423488, (20639305983 : ℚ) / 1152921504606846976⟩], ![⟨(-206901410933 : ℚ) / 1152921504606846976, (206901408753 : ℚ) / 1152921504606846976⟩, ⟨(-203841341369 : ℚ) / 1152921504606846976, (12740083835 : ℚ) / 72057594037927936⟩, ⟨(-10590145107 : ℚ) / 72057594037927936, (169442321713 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state71, box71⟩

end ABCFlow.Leg4Tangent.Q1
