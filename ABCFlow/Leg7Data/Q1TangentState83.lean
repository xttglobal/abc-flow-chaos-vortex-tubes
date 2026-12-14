/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-23797637389 : ℚ) / 144115188075855872, (190381096867 : ℚ) / 1152921504606846976⟩, ⟨(-10157841563 : ℚ) / 144115188075855872, (81262732497 : ℚ) / 1152921504606846976⟩, ⟨(-94743542663 : ℚ) / 1152921504606846976, (23685885663 : ℚ) / 288230376151711744⟩], ![⟨(-190400058327 : ℚ) / 144115188075855872, (190400058357 : ℚ) / 144115188075855872⟩, ⟨(-620552116647 : ℚ) / 1152921504606846976, (310276058323 : ℚ) / 576460752303423488⟩, ⟨(-90300452685 : ℚ) / 144115188075855872, (722403621489 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state83, box83⟩

end ABCFlow.Leg7Tangent.Q1
