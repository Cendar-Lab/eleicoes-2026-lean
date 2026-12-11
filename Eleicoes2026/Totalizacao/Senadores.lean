import Eleicoes2026.Nucleo.Totalizacao
import Eleicoes2026.Dados.Senador.AC
import Eleicoes2026.Dados.Zonas.Senador.AC
import Eleicoes2026.Dados.Senador.AL
import Eleicoes2026.Dados.Zonas.Senador.AL
import Eleicoes2026.Dados.Senador.AM
import Eleicoes2026.Dados.Zonas.Senador.AM
import Eleicoes2026.Dados.Senador.AP
import Eleicoes2026.Dados.Zonas.Senador.AP
import Eleicoes2026.Dados.Senador.BA
import Eleicoes2026.Dados.Zonas.Senador.BA
import Eleicoes2026.Dados.Senador.CE
import Eleicoes2026.Dados.Zonas.Senador.CE
import Eleicoes2026.Dados.Senador.DF
import Eleicoes2026.Dados.Zonas.Senador.DF
import Eleicoes2026.Dados.Senador.ES
import Eleicoes2026.Dados.Zonas.Senador.ES
import Eleicoes2026.Dados.Senador.GO
import Eleicoes2026.Dados.Zonas.Senador.GO
import Eleicoes2026.Dados.Senador.MA
import Eleicoes2026.Dados.Zonas.Senador.MA
import Eleicoes2026.Dados.Senador.MG
import Eleicoes2026.Dados.Zonas.Senador.MG
import Eleicoes2026.Dados.Senador.MS
import Eleicoes2026.Dados.Zonas.Senador.MS
import Eleicoes2026.Dados.Senador.MT
import Eleicoes2026.Dados.Zonas.Senador.MT
import Eleicoes2026.Dados.Senador.PA
import Eleicoes2026.Dados.Zonas.Senador.PA
import Eleicoes2026.Dados.Senador.PB
import Eleicoes2026.Dados.Zonas.Senador.PB
import Eleicoes2026.Dados.Senador.PE
import Eleicoes2026.Dados.Zonas.Senador.PE
import Eleicoes2026.Dados.Senador.PI
import Eleicoes2026.Dados.Zonas.Senador.PI
import Eleicoes2026.Dados.Senador.PR
import Eleicoes2026.Dados.Zonas.Senador.PR
import Eleicoes2026.Dados.Senador.RJ
import Eleicoes2026.Dados.Zonas.Senador.RJ
import Eleicoes2026.Dados.Senador.RN
import Eleicoes2026.Dados.Zonas.Senador.RN
import Eleicoes2026.Dados.Senador.RO
import Eleicoes2026.Dados.Zonas.Senador.RO
import Eleicoes2026.Dados.Senador.RR
import Eleicoes2026.Dados.Zonas.Senador.RR
import Eleicoes2026.Dados.Senador.RS
import Eleicoes2026.Dados.Zonas.Senador.RS
import Eleicoes2026.Dados.Senador.SC
import Eleicoes2026.Dados.Zonas.Senador.SC
import Eleicoes2026.Dados.Senador.SE
import Eleicoes2026.Dados.Zonas.Senador.SE
import Eleicoes2026.Dados.Senador.SP
import Eleicoes2026.Dados.Zonas.Senador.SP
import Eleicoes2026.Dados.Senador.TO
import Eleicoes2026.Dados.Zonas.Senador.TO

/-!
# Totalização das eleições de senador de 2026

Para cada unidade da Federação, o kernel do Lean confere que o total de cada candidato usado em
`Eleicoes2026.Senadores` é a soma dos seus votos nominais válidos em cada município e zona, sem parcela
repetida e sem candidato fora da lista. Onde não houve segundo turno, confere também que não há parcela
de segundo turno.
-/

namespace Eleicoes2026.Totalizacao.Senadores

open Eleicoes2026.Dados

theorem AC : ConfereTotalizacaoTurnos [Zonas.Senador.AC.turno1] [Zonas.Senador.AC.turno2]
    Senador.AC.turno1 Senador.AC.segundoTurno := by decide +kernel
theorem AL : ConfereTotalizacaoTurnos [Zonas.Senador.AL.turno1] [Zonas.Senador.AL.turno2]
    Senador.AL.turno1 Senador.AL.segundoTurno := by decide +kernel
theorem AM : ConfereTotalizacaoTurnos [Zonas.Senador.AM.turno1] [Zonas.Senador.AM.turno2]
    Senador.AM.turno1 Senador.AM.segundoTurno := by decide +kernel
theorem AP : ConfereTotalizacaoTurnos [Zonas.Senador.AP.turno1] [Zonas.Senador.AP.turno2]
    Senador.AP.turno1 Senador.AP.segundoTurno := by decide +kernel
theorem BA : ConfereTotalizacaoTurnos [Zonas.Senador.BA.turno1] [Zonas.Senador.BA.turno2]
    Senador.BA.turno1 Senador.BA.segundoTurno := by decide +kernel
theorem CE : ConfereTotalizacaoTurnos [Zonas.Senador.CE.turno1] [Zonas.Senador.CE.turno2]
    Senador.CE.turno1 Senador.CE.segundoTurno := by decide +kernel
theorem DF : ConfereTotalizacaoTurnos [Zonas.Senador.DF.turno1] [Zonas.Senador.DF.turno2]
    Senador.DF.turno1 Senador.DF.segundoTurno := by decide +kernel
theorem ES : ConfereTotalizacaoTurnos [Zonas.Senador.ES.turno1] [Zonas.Senador.ES.turno2]
    Senador.ES.turno1 Senador.ES.segundoTurno := by decide +kernel
theorem GO : ConfereTotalizacaoTurnos [Zonas.Senador.GO.turno1] [Zonas.Senador.GO.turno2]
    Senador.GO.turno1 Senador.GO.segundoTurno := by decide +kernel
theorem MA : ConfereTotalizacaoTurnos [Zonas.Senador.MA.turno1] [Zonas.Senador.MA.turno2]
    Senador.MA.turno1 Senador.MA.segundoTurno := by decide +kernel
theorem MG : ConfereTotalizacaoTurnos [Zonas.Senador.MG.turno1] [Zonas.Senador.MG.turno2]
    Senador.MG.turno1 Senador.MG.segundoTurno := by decide +kernel
theorem MS : ConfereTotalizacaoTurnos [Zonas.Senador.MS.turno1] [Zonas.Senador.MS.turno2]
    Senador.MS.turno1 Senador.MS.segundoTurno := by decide +kernel
theorem MT : ConfereTotalizacaoTurnos [Zonas.Senador.MT.turno1] [Zonas.Senador.MT.turno2]
    Senador.MT.turno1 Senador.MT.segundoTurno := by decide +kernel
theorem PA : ConfereTotalizacaoTurnos [Zonas.Senador.PA.turno1] [Zonas.Senador.PA.turno2]
    Senador.PA.turno1 Senador.PA.segundoTurno := by decide +kernel
theorem PB : ConfereTotalizacaoTurnos [Zonas.Senador.PB.turno1] [Zonas.Senador.PB.turno2]
    Senador.PB.turno1 Senador.PB.segundoTurno := by decide +kernel
theorem PE : ConfereTotalizacaoTurnos [Zonas.Senador.PE.turno1] [Zonas.Senador.PE.turno2]
    Senador.PE.turno1 Senador.PE.segundoTurno := by decide +kernel
theorem PI : ConfereTotalizacaoTurnos [Zonas.Senador.PI.turno1] [Zonas.Senador.PI.turno2]
    Senador.PI.turno1 Senador.PI.segundoTurno := by decide +kernel
theorem PR : ConfereTotalizacaoTurnos [Zonas.Senador.PR.turno1] [Zonas.Senador.PR.turno2]
    Senador.PR.turno1 Senador.PR.segundoTurno := by decide +kernel
theorem RJ : ConfereTotalizacaoTurnos [Zonas.Senador.RJ.turno1] [Zonas.Senador.RJ.turno2]
    Senador.RJ.turno1 Senador.RJ.segundoTurno := by decide +kernel
theorem RN : ConfereTotalizacaoTurnos [Zonas.Senador.RN.turno1] [Zonas.Senador.RN.turno2]
    Senador.RN.turno1 Senador.RN.segundoTurno := by decide +kernel
theorem RO : ConfereTotalizacaoTurnos [Zonas.Senador.RO.turno1] [Zonas.Senador.RO.turno2]
    Senador.RO.turno1 Senador.RO.segundoTurno := by decide +kernel
theorem RR : ConfereTotalizacaoTurnos [Zonas.Senador.RR.turno1] [Zonas.Senador.RR.turno2]
    Senador.RR.turno1 Senador.RR.segundoTurno := by decide +kernel
theorem RS : ConfereTotalizacaoTurnos [Zonas.Senador.RS.turno1] [Zonas.Senador.RS.turno2]
    Senador.RS.turno1 Senador.RS.segundoTurno := by decide +kernel
theorem SC : ConfereTotalizacaoTurnos [Zonas.Senador.SC.turno1] [Zonas.Senador.SC.turno2]
    Senador.SC.turno1 Senador.SC.segundoTurno := by decide +kernel
theorem SE : ConfereTotalizacaoTurnos [Zonas.Senador.SE.turno1] [Zonas.Senador.SE.turno2]
    Senador.SE.turno1 Senador.SE.segundoTurno := by decide +kernel
theorem SP : ConfereTotalizacaoTurnos [Zonas.Senador.SP.turno1] [Zonas.Senador.SP.turno2]
    Senador.SP.turno1 Senador.SP.segundoTurno := by decide +kernel
theorem TO : ConfereTotalizacaoTurnos [Zonas.Senador.TO.turno1] [Zonas.Senador.TO.turno2]
    Senador.TO.turno1 Senador.TO.segundoTurno := by decide +kernel

end Eleicoes2026.Totalizacao.Senadores
