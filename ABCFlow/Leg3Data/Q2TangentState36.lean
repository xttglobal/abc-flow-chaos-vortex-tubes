/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-16883057 : ℚ) / 1152921504606846976, (16882997 : ℚ) / 1152921504606846976⟩, ⟨(-6549487 : ℚ) / 1152921504606846976, (818683 : ℚ) / 144115188075855872⟩, ⟨(-2598733 : ℚ) / 1152921504606846976, (1299367 : ℚ) / 576460752303423488⟩], ![⟨(-3141252997 : ℚ) / 1152921504606846976, (196328313 : ℚ) / 72057594037927936⟩, ⟨(-490939401 : ℚ) / 576460752303423488, (981878795 : ℚ) / 1152921504606846976⟩, ⟨(-30779001 : ℚ) / 144115188075855872, (123116005 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state36, box36⟩

end ABCFlow.Leg3Tangent.Q2
