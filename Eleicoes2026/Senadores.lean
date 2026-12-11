import Eleicoes2026.Nucleo.Conferencia
import Eleicoes2026.Dados.Senador.AC
import Eleicoes2026.Dados.Senador.AL
import Eleicoes2026.Dados.Senador.AM
import Eleicoes2026.Dados.Senador.AP
import Eleicoes2026.Dados.Senador.BA
import Eleicoes2026.Dados.Senador.CE
import Eleicoes2026.Dados.Senador.DF
import Eleicoes2026.Dados.Senador.ES
import Eleicoes2026.Dados.Senador.GO
import Eleicoes2026.Dados.Senador.MA
import Eleicoes2026.Dados.Senador.MG
import Eleicoes2026.Dados.Senador.MS
import Eleicoes2026.Dados.Senador.MT
import Eleicoes2026.Dados.Senador.PA
import Eleicoes2026.Dados.Senador.PB
import Eleicoes2026.Dados.Senador.PE
import Eleicoes2026.Dados.Senador.PI
import Eleicoes2026.Dados.Senador.PR
import Eleicoes2026.Dados.Senador.RJ
import Eleicoes2026.Dados.Senador.RN
import Eleicoes2026.Dados.Senador.RO
import Eleicoes2026.Dados.Senador.RR
import Eleicoes2026.Dados.Senador.RS
import Eleicoes2026.Dados.Senador.SC
import Eleicoes2026.Dados.Senador.SE
import Eleicoes2026.Dados.Senador.SP
import Eleicoes2026.Dados.Senador.TO

/-!
# Senadores, 2026

Em 2026 cada unidade da Federação renovou duas das três vagas no Senado (Constituição, art. 46). Para cada uma, o
kernel do Lean confere que os dois candidatos que o TSE declarou eleitos são os dois mais votados em votos nominais
válidos.

O que estes teoremas não dizem: que cada urna registrou o voto do eleitor corretamente.
-/

namespace Eleicoes2026.Senadores

open Eleicoes2026.Dados

theorem AC : ConfereDoisEleitos Senador.AC.turno1 := by decide
theorem AL : ConfereDoisEleitos Senador.AL.turno1 := by decide
theorem AM : ConfereDoisEleitos Senador.AM.turno1 := by decide
theorem AP : ConfereDoisEleitos Senador.AP.turno1 := by decide
theorem BA : ConfereDoisEleitos Senador.BA.turno1 := by decide
theorem CE : ConfereDoisEleitos Senador.CE.turno1 := by decide
theorem DF : ConfereDoisEleitos Senador.DF.turno1 := by decide
theorem ES : ConfereDoisEleitos Senador.ES.turno1 := by decide
theorem GO : ConfereDoisEleitos Senador.GO.turno1 := by decide
theorem MA : ConfereDoisEleitos Senador.MA.turno1 := by decide
theorem MG : ConfereDoisEleitos Senador.MG.turno1 := by decide
theorem MS : ConfereDoisEleitos Senador.MS.turno1 := by decide
theorem MT : ConfereDoisEleitos Senador.MT.turno1 := by decide
theorem PA : ConfereDoisEleitos Senador.PA.turno1 := by decide
theorem PB : ConfereDoisEleitos Senador.PB.turno1 := by decide
theorem PE : ConfereDoisEleitos Senador.PE.turno1 := by decide
theorem PI : ConfereDoisEleitos Senador.PI.turno1 := by decide
theorem PR : ConfereDoisEleitos Senador.PR.turno1 := by decide
theorem RJ : ConfereDoisEleitos Senador.RJ.turno1 := by decide
theorem RN : ConfereDoisEleitos Senador.RN.turno1 := by decide
theorem RO : ConfereDoisEleitos Senador.RO.turno1 := by decide
theorem RR : ConfereDoisEleitos Senador.RR.turno1 := by decide
theorem RS : ConfereDoisEleitos Senador.RS.turno1 := by decide
theorem SC : ConfereDoisEleitos Senador.SC.turno1 := by decide
theorem SE : ConfereDoisEleitos Senador.SE.turno1 := by decide
theorem SP : ConfereDoisEleitos Senador.SP.turno1 := by decide
theorem TO : ConfereDoisEleitos Senador.TO.turno1 := by decide

end Eleicoes2026.Senadores
