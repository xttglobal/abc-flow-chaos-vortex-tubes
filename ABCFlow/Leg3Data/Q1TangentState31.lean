/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-4950763 : ℚ) / 1152921504606846976, (4950787 : ℚ) / 1152921504606846976⟩, ⟨(-1608161 : ℚ) / 576460752303423488, (3216319 : ℚ) / 1152921504606846976⟩, ⟨(-427669 : ℚ) / 576460752303423488, (106917 : ℚ) / 144115188075855872⟩], ![⟨(-1112454379 : ℚ) / 1152921504606846976, (278113599 : ℚ) / 288230376151711744⟩, ⟨(-673040289 : ℚ) / 1152921504606846976, (673040299 : ℚ) / 1152921504606846976⟩, ⟨(-8169393 : ℚ) / 72057594037927936, (65355143 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state31, box31⟩

end ABCFlow.Leg3Tangent.Q1
