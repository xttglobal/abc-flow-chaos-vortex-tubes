/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-6243449311 : ℚ) / 1152921504606846976, (6243449271 : ℚ) / 1152921504606846976⟩, ⟨(-7019392477 : ℚ) / 1152921504606846976, (877424071 : ℚ) / 144115188075855872⟩, ⟨(-727511643 : ℚ) / 1152921504606846976, (727511631 : ℚ) / 1152921504606846976⟩], ![⟨(-57951318737 : ℚ) / 576460752303423488, (14487829685 : ℚ) / 144115188075855872⟩, ⟨(-56101248225 : ℚ) / 576460752303423488, (112202496497 : ℚ) / 1152921504606846976⟩, ⟨(-11673208481 : ℚ) / 1152921504606846976, (1459151059 : ℚ) / 144115188075855872⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state89, box89⟩

end ABCFlow.Leg6Tangent.Q2
