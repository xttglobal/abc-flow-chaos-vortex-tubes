/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-1018838289331 : ℚ) / 1152921504606846976, (254709571813 : ℚ) / 288230376151711744⟩, ⟨(-1000281524513 : ℚ) / 1152921504606846976, (500140762249 : ℚ) / 576460752303423488⟩, ⟨(-78156118519 : ℚ) / 144115188075855872, (156312237033 : ℚ) / 288230376151711744⟩], ![⟨(-3378260091021 : ℚ) / 576460752303423488, (422282511391 : ℚ) / 72057594037927936⟩, ⟨(-6311714782185 : ℚ) / 1152921504606846976, (1577928695549 : ℚ) / 288230376151711744⟩, ⟨(-3865156535805 : ℚ) / 1152921504606846976, (3865156535821 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state116, box116⟩

end ABCFlow.Leg7Tangent.Q1
