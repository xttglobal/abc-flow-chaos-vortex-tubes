/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-186944865 : ℚ) / 576460752303423488, (373889151 : ℚ) / 1152921504606846976⟩, ⟨(-84091195 : ℚ) / 1152921504606846976, (84091183 : ℚ) / 1152921504606846976⟩, ⟨(-36482785 : ℚ) / 576460752303423488, (1140087 : ℚ) / 18014398509481984⟩], ![⟨(-17805648549 : ℚ) / 576460752303423488, (2225706073 : ℚ) / 72057594037927936⟩, ⟨(-524800671 : ℚ) / 288230376151711744, (2099202677 : ℚ) / 1152921504606846976⟩, ⟨(-1302808253 : ℚ) / 1152921504606846976, (1302808255 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state50, box50⟩

end ABCFlow.Leg3Tangent.Q2
