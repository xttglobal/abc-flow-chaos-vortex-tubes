/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-539998902431 : ℚ) / 1152921504606846976, (67499862559 : ℚ) / 144115188075855872⟩, ⟨(-45215843017 : ℚ) / 576460752303423488, (45215843019 : ℚ) / 576460752303423488⟩, ⟨(-52678502691 : ℚ) / 1152921504606846976, (52678502687 : ℚ) / 1152921504606846976⟩], ![⟨(-4064987884377 : ℚ) / 1152921504606846976, (2032493941833 : ℚ) / 576460752303423488⟩, ⟨(-81439226729 : ℚ) / 144115188075855872, (325756906921 : ℚ) / 576460752303423488⟩, ⟨(-377992292977 : ℚ) / 1152921504606846976, (377992292969 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state91, box91⟩

end ABCFlow.Leg8Tangent.Q2
