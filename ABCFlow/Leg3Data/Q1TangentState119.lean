/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-751192820475 : ℚ) / 576460752303423488, (1502385641563 : ℚ) / 1152921504606846976⟩, ⟨(-407655182679 : ℚ) / 576460752303423488, (815310365389 : ℚ) / 1152921504606846976⟩, ⟨(-295837537191 : ℚ) / 1152921504606846976, (73959384301 : ℚ) / 288230376151711744⟩], ![⟨(-708709975055 : ℚ) / 72057594037927936, (11339359601565 : ℚ) / 1152921504606846976⟩, ⟨(-3003755194471 : ℚ) / 576460752303423488, (6007510388943 : ℚ) / 1152921504606846976⟩, ⟨(-2143591222003 : ℚ) / 1152921504606846976, (267948902751 : ℚ) / 144115188075855872⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state119, box119⟩

end ABCFlow.Leg3Tangent.Q1
