/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-30010841 : ℚ) / 576460752303423488, (30010873 : ℚ) / 576460752303423488⟩, ⟨(-15264931 : ℚ) / 1152921504606846976, (15264941 : ℚ) / 1152921504606846976⟩, ⟨(-8996729 : ℚ) / 1152921504606846976, (8996731 : ℚ) / 1152921504606846976⟩], ![⟨(-7765948565 : ℚ) / 1152921504606846976, (1941487163 : ℚ) / 288230376151711744⟩, ⟨(-300812973 : ℚ) / 288230376151711744, (300812975 : ℚ) / 288230376151711744⟩, ⟨(-415620855 : ℚ) / 1152921504606846976, (51952607 : ℚ) / 144115188075855872⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state41, box41⟩

end ABCFlow.N0ReturnTangent.Q1
