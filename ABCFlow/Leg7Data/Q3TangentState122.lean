/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1930377292031 : ℚ) / 576460752303423488, (965188645921 : ℚ) / 288230376151711744⟩, ⟨(-1436202962469 : ℚ) / 1152921504606846976, (718101481243 : ℚ) / 576460752303423488⟩, ⟨(-136014146613 : ℚ) / 288230376151711744, (544056586457 : ℚ) / 1152921504606846976⟩], ![⟨(-3096776529687 : ℚ) / 144115188075855872, (24774212238539 : ℚ) / 1152921504606846976⟩, ⟨(-9039963375985 : ℚ) / 1152921504606846976, (1129995422007 : ℚ) / 144115188075855872⟩, ⟨(-3372387573513 : ℚ) / 1152921504606846976, (1686193786781 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state122, box122⟩

end ABCFlow.Leg7Tangent.Q3
