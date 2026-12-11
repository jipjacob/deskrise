<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <b>Português (Brasil)</b> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Sua mesa de altura ajustável, levantada para você.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Baixar o DeskRise</b></a> · macOS 14 ou posterior
</p>

<p align="center"><img src="../images/menu.png" alt="O menu do DeskRise" width="420"></p>

O DeskRise é um pequeno app de barra de menus para Mac que funciona com a sua mesa de altura ajustável por Bluetooth.

- Levanta a mesa depois de uma hora sentado (você escolhe o tempo)
- Avisa antes, e você pode adiar
- Pausa enquanto você está longe do Mac
- **Sentar Agora** e **Levantar Agora** pela barra de menus
- Avisa quando sai uma nova versão
- Gratuito e de código aberto, sem contas, sem rastreamento
- Em 14 idiomas: inglês, chinês (simplificado e tradicional), japonês, coreano, alemão, francês, espanhol, português (Brasil), italiano, holandês, polonês, russo e turco

## Mesas compatíveis

| Mesa | Situação |
|---|---|
| IKEA IDÅSEN (Linak) | Testada |
| Outras mesas Linak com Bluetooth (o app *Desk Control*) | Deve funcionar, mas a altura exibida pode não ser exata |
| Mesas TiMOTION com o dongle Bluetooth TWD1 (o app *Smart Move+*) | Testada |

Você precisa de um Mac com Bluetooth e macOS 14 Sonoma ou posterior.

Sua mesa não está na lista? Muitas mesas usam os mesmos poucos controladores Bluetooth, então ela pode estar perto de funcionar. Veja [Ajude a adicionar sua mesa](#ajude-a-adicionar-sua-mesa).

## Instalação

1. Baixe o `DeskRise-x.y.z.zip` da [versão mais recente](https://github.com/jipjacob/deskrise/releases/latest).
2. Descompacte e arraste o **DeskRise** para a pasta **Aplicativos**.
3. Abra o DeskRise. O macOS diz que não consegue verificar se o app está livre de software malicioso. Clique em **OK**.
4. Abra **Ajustes do Sistema → Privacidade e Segurança**, role para baixo e clique em **Abrir Mesmo Assim** ao lado da mensagem sobre o DeskRise. Confirme com sua senha ou com o Touch ID.
   *No macOS 14 Sonoma: clique com o botão direito no DeskRise em Aplicativos, escolha **Abrir** e depois **Abrir** de novo.*
5. Permita que o DeskRise use o **Bluetooth** e envie **notificações**.
6. Procure o ícone do DeskRise na barra de menus, no canto superior direito da tela. O DeskRise não tem ícone no Dock nem janela principal; tudo fica nesse menu.

Os passos 3 e 4 são necessários só uma vez. O macOS pergunta porque o DeskRise é gratuito e não é assinado com um certificado pago de desenvolvedor da Apple. A Apple explica isso em [Abrir um app de um desenvolvedor desconhecido no Mac](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Todo o código está aqui, se você quiser conferir o que ele faz.

### Atualização

Quando uma nova versão sai, o DeskRise avisa uma vez e a mostra no topo do menu. Escolha-a para abrir a página de download. Baixe a nova versão e arraste-a para Aplicativos, substituindo a antiga. Seus ajustes são mantidos. O macOS pede a permissão de Bluetooth de novo; permita.

## Conecte sua mesa

Na primeira vez que você abre o DeskRise, a janela de ajustes abre e começa a procurar mesas por perto.

1. Feche o app da mesa no celular (*Desk Control* ou *Smart Move+*). Uma mesa aceita só uma conexão por vez.
2. **IDÅSEN:** mantenha pressionado o botão de Bluetooth no painel de controle até a luz piscar em azul. Você só precisa fazer isso uma vez.
3. Escolha sua mesa na lista (por exemplo, "Desk 1234") e clique em **Usar Esta Mesa**.
4. Defina sua **altura em pé**: coloque a mesa na posição em que você gosta de ficar em pé e clique em **Usar Altura Atual** ao lado. Faça o mesmo para a **altura sentado**, para onde o **Sentar Agora** leva a mesa.
5. Ative **Abrir no início da sessão** para o DeskRise estar em execução toda vez que você iniciar a sessão.

<p align="center"><img src="../images/settings.png" alt="Ajustes do DeskRise" width="480"></p>

## Como funciona

- O timer corre enquanto a mesa está mais perto da sua altura sentado do que da altura em pé. Depois de 60 minutos você recebe uma notificação e, 30 segundos depois, a mesa sobe até a altura em pé. Você pode mudar os dois tempos nos ajustes.
- A barra de menus mostra quanto falta para a mesa subir. No menu você pode **Adiar 10 min**, **Reiniciar Timer**, levantar a mesa agora com **Levantar Agora**, levá-la à altura sentado com **Sentar Agora** ou desativar **Levantar Automaticamente**.
- Quando você abaixa a mesa de novo, o timer recomeça.
- Enquanto você está ausente, o timer fica parado e continua quando você volta. Você conta como ausente quando a tela está bloqueada, o Mac está em repouso, você não toca no teclado nem no mouse há 10 minutos ou a mesa está fora de alcance há 10 minutos.
- Em um novo dia, o timer recomeça do zero.
- O painel de controle sempre tem prioridade. Se você apertar um botão na mesa enquanto o DeskRise a move, ou se o sistema anticolisão da mesa a parar, o DeskRise para de empurrar imediatamente.

O DeskRise não tem contas, análises nem rastreamento. A única coisa que ele faz online é perguntar ao GitHub uma vez por dia se há uma nova versão; nada sobre você é enviado. Você pode desativar isso nos ajustes com **Buscar atualizações automaticamente**.

## Perguntas frequentes

**O macOS pede a permissão de Bluetooth de novo depois de uma atualização.**
É esperado. Sem um certificado pago de desenvolvedor, o macOS vê cada nova versão como um app diferente. Permita de novo.

**Minha mesa fica sem energia à noite (um timer de tomada). Preciso pareá-la de novo?**
Não. A mesa mantém os pareamentos quando perde a energia. O DeskRise espera e se reconecta sozinho quando a mesa volta a ter energia. Se mesmo assim não conectar, aperte uma vez o botão de Bluetooth da mesa.

**A mesa pode se mexer quando não há ninguém?**
Não. O DeskRise só levanta a mesa enquanto você está no Mac e sempre avisa antes. Quando a tela está bloqueada, o Mac está em repouso ou você não o usa há 10 minutos, o timer espera.

**A barra de menus mostra um ícone de tomada.**
O DeskRise não está conectado à mesa. A mesa está ligada e ao alcance, e o app do celular está fechado? A janela de ajustes mostra mais detalhes.

**Como desinstalo o DeskRise?**
Encerre-o pelo menu, remova-o de **Ajustes do Sistema → Geral → Itens de Início**, se você o adicionou, e apague-o de Aplicativos. Para remover também os ajustes dele, execute `defaults delete io.github.jipjacob.deskrise` no Terminal.

## Ajude a adicionar sua mesa

O DeskRise foi feito para que outras marcas de mesa possam ser adicionadas. A maioria das mesas de altura ajustável com app usa um controlador Bluetooth de um entre poucos fabricantes (Linak, TiMOTION, Jiecang e outros), e cada um precisa de um pequeno *driver* que conheça seus comandos.

**Você não precisa programar para ajudar.** [Abra uma issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) e conte para nós:

1. A marca e o modelo da mesa e a marca do controlador (muitas vezes numa etiqueta na caixa sob o tampo).
2. O app de celular que você usa para controlá-la.
3. O nome da mesa no Bluetooth, como aparece na lista de mesas do DeskRise ou nos ajustes de Bluetooth do celular.
4. Se puder: uma captura de tela dos serviços da mesa no app gratuito *nRF Connect* (iPhone ou Android) e o que seus valores fazem enquanto a mesa se move.

**Se você programa,** veja [Adicionando outra marca de mesa](#adicionando-outra-marca-de-mesa) abaixo. Você vai precisar da própria mesa para testar. Pull requests são bem-vindos.

## Compile você mesmo

Você precisa do Xcode 16 ou posterior.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

A lógica (timer, protocolos das mesas, movimento da mesa, ajustes) fica no pacote Swift `DeskRiseKit` e tem testes:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` gera um `dist/DeskRise-1.0.0.zip` universal, com assinatura ad hoc. O projeto do Xcode é gerado a partir do `project.yml` com o [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); execute `xcodegen generate` depois de adicionar arquivos ao app.

### Adicionando outra marca de mesa

Cada marca é um `DeskDriver` em `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Ele diz quais características Bluetooth usar, como ler a altura e qual comando leva a mesa a uma altura. Para adicionar uma:

1. Adicione um case a `DeskKind` com a faixa de altura e o serviço Bluetooth que ela anuncia.
2. Escreva o protocolo (análise e comandos) com testes, como em `Linak.swift` e `Timotion.swift`.
3. Adicione um driver e retorne-o em `DeskKind.driver`.
4. Adicione os serviços da marca à lista de descoberta em `DeskRise/BluetoothDeskLink.swift` e `DeskScanner.swift`, que hoje conhecem Linak e TiMOTION.

O ciclo de movimento e o timer funcionam com qualquer driver. Antes de começar, [abra uma issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) para que os outros saibam que você está nisso. Pull requests são bem-vindos.

## Créditos

Os protocolos das mesas foram descobertos por outras pessoas. Obrigado:

- [idasen](https://github.com/newAM/idasen) e [linak-controller](https://github.com/rhyst/linak-controller) pelo protocolo Linak
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) pelo protocolo TiMOTION TWD1

IKEA, IDÅSEN, Linak e TiMOTION são marcas registradas de seus respectivos donos. O DeskRise não é afiliado a nenhum deles.

## Licença

[MIT](../../LICENSE)
