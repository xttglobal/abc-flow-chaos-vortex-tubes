/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State32
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6099215 : ℚ) / 72057594037927936, (97587423 : ℚ) / 1152921504606846976⟩, ⟨(-7192099 : ℚ) / 144115188075855872, (7192097 : ℚ) / 144115188075855872⟩, ⟨(-16778829 : ℚ) / 1152921504606846976, (4194707 : ℚ) / 288230376151711744⟩], ![⟨(-2663858747 : ℚ) / 144115188075855872, (21310869943 : ℚ) / 1152921504606846976⟩, ⟨(-1436781527 : ℚ) / 144115188075855872, (5747126105 : ℚ) / 576460752303423488⟩, ⟨(-1200162959 : ℚ) / 576460752303423488, (1200162959 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨M0QuadraticTrace.state32, box32⟩

end ABCFlow.M0QuadraticTangentTrace
