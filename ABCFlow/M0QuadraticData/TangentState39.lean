/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State39
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-517897793 : ℚ) / 1152921504606846976, (129474433 : ℚ) / 288230376151711744⟩, ⟨(-149951851 : ℚ) / 1152921504606846976, (37487959 : ℚ) / 288230376151711744⟩, ⟨(-77554191 : ℚ) / 1152921504606846976, (77554191 : ℚ) / 1152921504606846976⟩], ![⟨(-85332491219 : ℚ) / 1152921504606846976, (42666245561 : ℚ) / 576460752303423488⟩, ⟨(-2182854411 : ℚ) / 144115188075855872, (1091427205 : ℚ) / 72057594037927936⟩, ⟨(-1376390071 : ℚ) / 288230376151711744, (1376390071 : ℚ) / 288230376151711744⟩]]

def state39 : QuadraticTangentState := ⟨M0QuadraticTrace.state39, box39⟩

end ABCFlow.M0QuadraticTangentTrace
