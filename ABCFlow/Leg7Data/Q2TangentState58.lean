/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1764801939 : ℚ) / 576460752303423488, (1764803149 : ℚ) / 576460752303423488⟩, ⟨(-1539703305 : ℚ) / 1152921504606846976, (192462915 : ℚ) / 144115188075855872⟩, ⟨(-1288456683 : ℚ) / 1152921504606846976, (1288456683 : ℚ) / 1152921504606846976⟩], ![⟨(-9017509879 : ℚ) / 72057594037927936, (144280160573 : ℚ) / 1152921504606846976⟩, ⟨(-16033197407 : ℚ) / 1152921504606846976, (16033197417 : ℚ) / 1152921504606846976⟩, ⟨(-12836489665 : ℚ) / 1152921504606846976, (6418244833 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state58, box58⟩

end ABCFlow.Leg7Tangent.Q2
