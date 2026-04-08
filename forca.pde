// Estados do Jogo
final int ESTADO_MENU = 0;
final int ESTADO_JOGANDO = 1;
final int ESTADO_FIM = 2;
int estadoAtual = ESTADO_MENU;

// Dados do Jogo
String[] temas = {"FRUTAS", "TECNOLOGIA", "PAISES"};
String[][] bancosDePalavras = {
  {"ABACAXI", "MORANGO", "CARAMBOLA", "TANGERINA", "MELANCIA", "LARANJA", "UVA", "PERA", "MACA", "AMORA"},
  {"ALGORITMO", "PROCESSADOR", "PROGRAMACAO", "INTERNET", "BANCO DE DADOS", "MONITOR", "ROTEADOR", "TECLADO", "COOLER", "CAIXA DE SOM"},
  {"BRASIL", "ARGENTINA", "DINAMARCA", "JAPAO", "AUSTRALIA", "ALEMANHA", "ESTADOS UNIDOS", "BELGICA", "HUNGRIA", "NORUEGA"}
};
String temaAtual;
String palavraSecreta;
ArrayList<Character> letrasChutadas;
int erros;
int maxErros = 6;
String mensagemFim = "";

// Configuração dos Botões do Menu
int botaoW = 200;
int botaoH = 50;
int botaoX;
int[] botoesY = {150, 220, 290};

void setup() {
  size(800, 500);
  textAlign(CENTER, CENTER);
  botaoX = width / 2 - botaoW / 2;
  letrasChutadas = new ArrayList<Character>();
  
}

void draw() {
  background(240);
  
  switch (estadoAtual) {
    case ESTADO_MENU:
      desenharMenu();
      break;
    case ESTADO_JOGANDO:
      desenharJogo();
      break;
    case ESTADO_FIM:
      desenharFim();
      break;
  }
}

// --- Funções do Menu ---

void desenharMenu() {
  fill(50);
  textSize(40);
  text("JOGO DA FORCA", width/2, 60);
  textSize(20);
  text("Selecione um Tema:", width/2, 110);
  
  for (int i = 0; i < temas.length; i++) {
    if (mouseX > botaoX && mouseX < botaoX + botaoW && mouseY > botoesY[i] && mouseY < botoesY[i] + botaoH) {
      fill(100, 150, 250);
    } else {
      fill(100);
    }
    
    rect(botaoX, botoesY[i], botaoW, botaoH, 10);
    fill(255);
    textSize(22);
    text(temas[i], width/2, botoesY[i] + botaoH/2);
  }
}

void mousePressed() {
  if (estadoAtual == ESTADO_MENU) {
    for (int i = 0; i < temas.length; i++) {
      if (mouseX > botaoX && mouseX < botaoX + botaoW && mouseY > botoesY[i] && mouseY < botoesY[i] + botaoH) {
        iniciarJogo(i);
        break;
      }
    }
  } else if (estadoAtual == ESTADO_FIM) {
    estadoAtual = ESTADO_MENU;
  }
}

// --- Lógica do Jogo ---

void iniciarJogo(int indiceTema) {
  temaAtual = temas[indiceTema];
  String[] palavras = bancosDePalavras[indiceTema];
  palavraSecreta = palavras[int(random(palavras.length))];
  letrasChutadas.clear();
  erros = 0;
  estadoAtual = ESTADO_JOGANDO;
}

void keyPressed() {
  if (estadoAtual == ESTADO_JOGANDO) {
    // Aceita apenas letras de A-Z (e ' ' espaço)
    if ((key >= 'a' && key <= 'z') || (key >= 'A' && key <= 'Z') || key == ' ') {
      char letra = str(key).toUpperCase().charAt(0);
      
      // Verifica se a letra já foi chutada
      if (!letrasChutadas.contains(letra)) {
        letrasChutadas.add(letra);
        
        // Verifica se errou
        if (palavraSecreta.indexOf(letra) == -1) {
          erros++;
        }
      }
      
      verificarFimDeJogo();
    }
  }
}

void verificarFimDeJogo() {
  // Verificar Derrota
  if (erros >= maxErros) {
    estadoAtual = ESTADO_FIM;
    mensagemFim = "GAME OVER!\nA palavra era: " + palavraSecreta;
  }
  
  // Verificar Vitória
  boolean ganhou = true;
  for (int i = 0; i < palavraSecreta.length(); i++) {
    char c = palavraSecreta.charAt(i);
    if (c != ' ' && !letrasChutadas.contains(c)) {
      ganhou = false;
      break;
    }
  }
  
  if (ganhou) {
    estadoAtual = ESTADO_FIM;
    mensagemFim = "PARABÉNS! VOCÊ VENCEU!";
  }
}

// --- Visual do Jogo ---

void desenharJogo() {
  // Painel Esquerdo - Info e Palavra
  desenharPainelInfo();
  
  // Painel Direito - Boneco
  desenharForcaEBoneco();
}

void desenharPainelInfo() {
  fill(50);
  textSize(20);
  textAlign(LEFT);
  text("Tema: " + temaAtual, 30, 40);
  text("Erros: " + erros + "/" + maxErros, 30, 70);
  
  // Exibir Letras Chutadas
  text("Letras tentadas:", 30, 110);
  String chutadasStr = "";
  for (char c : letrasChutadas) {
    chutadasStr += c + " ";
  }
  textSize(16);
  fill(100);
  text(chutadasStr, 30, 140, 300, 100); // Texto com quebra automática
  
  // Exibir Palavra
  textAlign(CENTER);
  fill(0);
  textSize(35);
  String palavraExibida = "";
  for (int i = 0; i < palavraSecreta.length(); i++) {
    char c = palavraSecreta.charAt(i);
    if (c == ' ') {
      palavraExibida += "  "; // Espaço maior para separar palavras compostas
    } else if (letrasChutadas.contains(c)) {
      palavraExibida += c + " ";
    } else {
      palavraExibida += "_ ";
    }
  }
  text(palavraExibida, 200, 400); // Posição centralizada no painel esquerdo
}

void desenharForcaEBoneco() {
  pushMatrix();
  translate(550, 100); 
  
  stroke(100, 70, 40);
  strokeWeight(8);
  noFill();
  
  // Estrutura da Forca
  line(0, 300, 150, 300);
  line(50, 300, 50, 0);   
  line(50, 0, 180, 0);    
  
  strokeWeight(4);
  line(180, 0, 180, 40); 
  
  // Boneco com erros (parte corporal etc)
  stroke(0);
  if (erros > 0) ellipse(180, 65, 50, 50); // Cabeça
  if (erros > 1) line(180, 90, 180, 200);   // Corpo
  if (erros > 2) line(180, 110, 140, 150);  // Braço E
  if (erros > 3) line(180, 110, 220, 150);  // Braço D
  if (erros > 4) line(180, 200, 140, 250);  // Perna E
  if (erros > 5) line(180, 200, 220, 250);  // Perna D
  
  popMatrix();
  
 
  strokeWeight(1);
  stroke(0);
}

// final

void desenharFim() {
  fill(50, 200);
  rect(0, 0, width, height); // Fundo semi-transparente
  
  fill(255);
  textSize(40);
  text(mensagemFim, width/2, height/2 - 20);
  
  textSize(20);
  fill(200);
  text("Clique em qualquer lugar para voltar ao menu", width/2, height/2 + 60);
}
