/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-132138056439 : ℚ) / 1152921504606846976, (132138057577 : ℚ) / 1152921504606846976⟩, ⟨(-7422890529 : ℚ) / 144115188075855872, (59383124239 : ℚ) / 1152921504606846976⟩, ⟨(-45387468823 : ℚ) / 576460752303423488, (90774937647 : ℚ) / 1152921504606846976⟩], ![⟨(-1065482563185 : ℚ) / 1152921504606846976, (1065482564379 : ℚ) / 1152921504606846976⟩, ⟨(-227336933979 : ℚ) / 576460752303423488, (113668466989 : ℚ) / 288230376151711744⟩, ⟨(-693365724731 : ℚ) / 1152921504606846976, (693365724757 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state81, box81⟩

end ABCFlow.Leg7Tangent.Q2
