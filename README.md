# Zotint para Writer

[Baixar o Zotint 0.1.0 para teste](https://github.com/Wisleyv/zotero-libreoffice-integration/releases/tag/zotint-v0.1.0)

O Zotint acrescenta quatro atalhos na aba **Extensão** do LibreOffice Writer. Da esquerda para a direita, os ícones permitem inserir ou editar uma citação, inserir ou editar a bibliografia, atualizar o documento e abrir as preferências do documento. Passe o mouse sobre cada ícone para ler o rótulo em português.

## Instalação no Windows

1. Confirme que a barra oficial do Zotero funciona em um ODT de teste. Se estiver ausente, feche o LibreOffice e use a [instalação pelo Zotero](https://www.zotero.org/support/word_processor_plugin_installation) em Configurações → Citar. Confirme que o LibreOffice tem Java habilitado e compatível com sua arquitetura.
2. Baixe **Zotint-Writer-0.1.0.oxt** nos arquivos da versão. O pacote antigo da pasta install pertence à integração de 2020 e pode substituir o plugin oficial.
3. No Writer, abra o gerenciador de extensões com **Ctrl+Alt+E**, clique em **Adicionar**, selecione o OXT e instale para o usuário atual. Salve os documentos e reinicie o LibreOffice.
4. Na interface em abas, escolha **Extensão**. Com o Zotero aberto, teste a inserção de uma citação e da bibliografia em uma cópia do documento. Na interface clássica continua disponível a barra oficial.

Para reverter, remova apenas **Zotint para Writer** pelo gerenciador e reinicie. O plugin oficial permanece instalado. O Zotint não contém Java, macros ou um serviço próprio. Os botões dependem do serviço do Zotero.

## Verificação e manutenção

Em PowerShell, na raiz deste repositório, execute `.\scripts\package.ps1` para validar os XML e gerar o OXT em `dist`. O pacote inclui somente os três arquivos de `zotint/`. A versão vem de `description.xml`. Para conferir o download, execute `Get-FileHash -Algorithm SHA256 "$HOME\Downloads\Zotint-Writer-0.1.0.oxt"` e compare com o SHA-256 da versão publicada.

Teste em Windows 11, Writer 26.8.3.1, Zotero 10.0.3 e plugin 9.0.2 com Java 11 x64. A aba e a barra oficial produziram texto, dados de citação e estilos de parágrafo equivalentes em duas cópias de um ODT sintético de 49 páginas com 153 citações múltiplas, nota, tabela e bibliografia antes do apêndice. As citações repetem duas obras. Esse teste não mede o desempenho com 153 obras diferentes. A cobertura de revisões pendentes é limitada.

O registro de comandos na NotebookBar deriva do [trabalho de Julakali e Rosmaninho](https://github.com/Rosmaninho/zotero-libreoffice-integration/commit/fb17c3fe). Os arquivos históricos abaixo descrevem a implementação anterior e ficam fora do pacote Zotint.

---

# Zotero LibreOffice Integration with Tabbed UI support

Zotero LibreOffice Integration comprises extensions for LibreOffice/OpenOffice.org/NeoOffice and Zotero that communicate using local web servers. This fork supports the Tabbed UI from LibreOffice.
Credit to Julakali (https://github.com/julakali)

<p align="center">
<img src="https://github.com/Rosmaninho/zotero-libreoffice-integration/blob/master/TabbedUI_support.png"  width="800" height="220" />
</p>


## Build Requirements

- [Eclipse](https://www.eclipse.org/downloads/?)
- [LibreOffice 5.3+](http://www.libreoffice.org/download/download/)
- [Oracle JDK](http://www.oracle.com/technetwork/java/javase/downloads/index-jsp-138363.html) (currently 1.8.0u121)

LibreOffice SDK is not required.

To build:

1.  Run `scripts/symlink_sdk`
1.  Open Eclipse and import this project into your workspace.
1.  Right-click the project in the Eclipse Package Explorer and select "Java Build Path." Click the libraries tab and ensure that all referenced files exist, or else correct the paths.
1.  Double-click Zotero.jardesc. Click "Finish" to build Zotero.jar.
1.  Run `buildoxt.sh` from within the `build` directory to build `install/Zotero_OpenOffice_Integration.oxt`
1.  Install `Zotero_OpenOffice_Integration.oxt` into LibreOffice, either by choosing "Reinstall Extension" from within the Zotero preferences, by installing it manually from within LibreOffice, or by using `unopkg` from the command line.

## Development Starter's Guide

This extension is fairly straightforward. It consists of a LibreOffice UNO based java extension for LibreOffice.
The [UNO runtime](https://wiki.openoffice.org/wiki/Documentation/DevGuide/OpenOffice.org_Developers_Guide) allows various
programming languages to interface with a running LibreOffice process. The extension code is initialized by LibreOffice
and starts execution in [ZoteroOpenOfficeIntegrationImpl.java](https://github.com/zotero/zotero-libreoffice-integration/blob/2183efa/build/source/org/zotero/integration/ooo/comp/ZoteroOpenOfficeIntegrationImpl.java#L40-L40).

Communication between Zotero and LibreOffice is mediated in [zoteroOpenOfficeIntegration.js](https://github.com/zotero/zotero-libreoffice-integration/blob/2183efa/components/zoteroOpenOfficeIntegration.js#L38)
where a TCP socket is initialized and used for both sending and receiving messages. The complimentary socket connection on the 
LibreOffice extension end is found in [CommServer.java](https://github.com/zotero/zotero-libreoffice-integration/blob/2183efa/build/source/org/zotero/integration/ooo/comp/CommServer.java#L14).

The Java extension code can be debugged directly during runtime. Follow [these](https://help.libreoffice.org/Common/Start_Parameters#Java_Start_parameter)
instructions to enable debugging in LibreOffice. Attempt performing a Zotero action in LibreOffice, which will freeze the
process until a debugging client connects. Create a remote debugging configuration in Eclipse and run it. LibreOffice will
unfreeze. If you add breakpoints in Eclipse they will be triggered freezing the LibreOffice process and allowing you to
inspect the execution environment. This technique can be used to debug on remote or virtual machines too.
