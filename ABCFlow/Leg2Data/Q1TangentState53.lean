/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-838050675 : ℚ) / 1152921504606846976, (838050149 : ℚ) / 1152921504606846976⟩, ⟨(-120092183 : ℚ) / 576460752303423488, (30023045 : ℚ) / 144115188075855872⟩, ⟨(-206311545 : ℚ) / 1152921504606846976, (206311547 : ℚ) / 1152921504606846976⟩], ![⟨(-29610783537 : ℚ) / 576460752303423488, (59221566701 : ℚ) / 1152921504606846976⟩, ⟨(-3718238859 : ℚ) / 1152921504606846976, (464779857 : ℚ) / 144115188075855872⟩, ⟨(-2681978287 : ℚ) / 1152921504606846976, (167623643 : ℚ) / 72057594037927936⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state53, box53⟩

end ABCFlow.Leg2Tangent.Q1
