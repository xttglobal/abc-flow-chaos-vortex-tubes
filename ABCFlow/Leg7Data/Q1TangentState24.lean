/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-353085 : ℚ) / 288230376151711744, (353081 : ℚ) / 288230376151711744⟩, ⟨(-567471 : ℚ) / 576460752303423488, (1134919 : ℚ) / 1152921504606846976⟩, ⟨(-222519 : ℚ) / 1152921504606846976, (222519 : ℚ) / 1152921504606846976⟩], ![⟨(-310972549 : ℚ) / 1152921504606846976, (155486275 : ℚ) / 576460752303423488⟩, ⟨(-31222259 : ℚ) / 144115188075855872, (31222259 : ℚ) / 144115188075855872⟩, ⟨(-45687679 : ℚ) / 1152921504606846976, (45687677 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state24, box24⟩

end ABCFlow.Leg7Tangent.Q1
