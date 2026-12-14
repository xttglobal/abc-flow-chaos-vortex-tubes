/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State142
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box142 : Fin 2 → JetChecker.Box := ![![⟨(-404536399533 : ℚ) / 576460752303423488, (101134100253 : ℚ) / 144115188075855872⟩, ⟨(-105035448181 : ℚ) / 576460752303423488, (105035448249 : ℚ) / 576460752303423488⟩, ⟨(-212176837933 : ℚ) / 1152921504606846976, (53044209481 : ℚ) / 288230376151711744⟩], ![⟨(-4446787521227 : ℚ) / 576460752303423488, (4446787522121 : ℚ) / 576460752303423488⟩, ⟨(-1431546030361 : ℚ) / 1152921504606846976, (1431546030439 : ℚ) / 1152921504606846976⟩, ⟨(-333705096081 : ℚ) / 288230376151711744, (1334820384323 : ℚ) / 1152921504606846976⟩]]

def state142 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state142, box142⟩

end ABCFlow.Leg6Tangent.Q2
