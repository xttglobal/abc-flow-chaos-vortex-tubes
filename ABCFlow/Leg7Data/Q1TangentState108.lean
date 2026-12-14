/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-538864292535 : ℚ) / 1152921504606846976, (16839509015 : ℚ) / 36028797018963968⟩, ⟨(-99403121771 : ℚ) / 288230376151711744, (198806243547 : ℚ) / 576460752303423488⟩, ⟨(-31382874435 : ℚ) / 144115188075855872, (125531497735 : ℚ) / 576460752303423488⟩], ![⟨(-507612517531 : ℚ) / 144115188075855872, (1015225035171 : ℚ) / 288230376151711744⟩, ⟨(-1305424256161 : ℚ) / 576460752303423488, (1305424256157 : ℚ) / 576460752303423488⟩, ⟨(-1557585749307 : ℚ) / 1152921504606846976, (778792874657 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state108, box108⟩

end ABCFlow.Leg7Tangent.Q1
