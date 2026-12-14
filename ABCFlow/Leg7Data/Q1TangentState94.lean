/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-104029186525 : ℚ) / 144115188075855872, (832233484421 : ℚ) / 1152921504606846976⟩, ⟨(-28550644185 : ℚ) / 288230376151711744, (114202576745 : ℚ) / 1152921504606846976⟩, ⟨(-70147339487 : ℚ) / 1152921504606846976, (70147339481 : ℚ) / 1152921504606846976⟩], ![⟨(-6581631483691 : ℚ) / 1152921504606846976, (6581631484533 : ℚ) / 1152921504606846976⟩, ⟨(-862301900179 : ℚ) / 1152921504606846976, (862301900173 : ℚ) / 1152921504606846976⟩, ⟨(-262579793319 : ℚ) / 576460752303423488, (32822474165 : ℚ) / 72057594037927936⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state94, box94⟩

end ABCFlow.Leg7Tangent.Q1
