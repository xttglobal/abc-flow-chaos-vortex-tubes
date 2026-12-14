/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4694430633453 : ℚ) / 1152921504606846976, (2347215317193 : ℚ) / 576460752303423488⟩, ⟨(-814621363315 : ℚ) / 1152921504606846976, (407310681649 : ℚ) / 576460752303423488⟩, ⟨(-121431779583 : ℚ) / 576460752303423488, (15178972447 : ℚ) / 72057594037927936⟩], ![⟨(-30449036839269 : ℚ) / 1152921504606846976, (30449036840303 : ℚ) / 1152921504606846976⟩, ⟨(-1295446607377 : ℚ) / 288230376151711744, (5181786429535 : ℚ) / 1152921504606846976⟩, ⟨(-380122853319 : ℚ) / 288230376151711744, (380122853323 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state125, box125⟩

end ABCFlow.N0ReturnTangent.Q1
