<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Собака, которая не лает</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
<style>
:root{
  --gold:#d4a574;--gold-b:#e8c898;--gold-d:#8a6a4a;
  --paper:#e8e0d0;--paper-d:#a8a090;
  --blue:#4a9eff;--red:#c84a4a;--green:#4ac87a;--gray:#888;--pink:#e8a0c0;
  --serif:'Cormorant Garamond',serif;--sans:'Inter',sans-serif;
  --ease:cubic-bezier(0.4,0,0.2,1);
}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:100%;height:100%;overflow:hidden;background:#000;
  font-family:var(--sans);color:var(--paper);user-select:none;-webkit-font-smoothing:antialiased}
#app{position:relative;width:100vw;height:100vh;overflow:hidden;
  background:radial-gradient(ellipse at 50% 0%,#1e1a2e 0%,transparent 50%),
  radial-gradient(ellipse at 80% 100%,#2a1a1a 0%,transparent 50%),
  linear-gradient(180deg,#05050a 0%,#0a0a12 50%,#05050a 100%)}
#app::after{content:'';position:absolute;inset:0;pointer-events:none;z-index:2;
  background:radial-gradient(ellipse at center,transparent 40%,rgba(0,0,0,0.75) 100%)}
#rain{position:absolute;inset:0;pointer-events:none;z-index:5;overflow:hidden;opacity:0;transition:opacity 1s}
#rain.active{opacity:.5}
.drop{position:absolute;width:1px;height:60px;
  background:linear-gradient(180deg,transparent,rgba(180,200,255,.6));
  animation:fall linear infinite}
@keyframes fall{to{transform:translateY(110vh)}}

.screen{position:absolute;inset:0;display:flex;flex-direction:column;
  align-items:center;justify-content:center;gap:18px;padding:40px;
  opacity:0;pointer-events:none;transition:opacity .5s var(--ease);z-index:1}
.screen.active{opacity:1;pointer-events:all;z-index:10}

.title-frame{position:relative;padding:60px 70px;text-align:center}
.title-frame::before,.title-frame::after{content:'';position:absolute;
  width:50px;height:50px;border:1px solid var(--gold);opacity:.4}
.title-frame::before{top:0;left:0;border-right:none;border-bottom:none}
.title-frame::after{bottom:0;right:0;border-left:none;border-top:none}
.title-orn{color:var(--gold);font-size:12px;letter-spacing:8px;
  text-transform:uppercase;margin-bottom:20px;opacity:.7;font-weight:300}
h1.main{font-family:var(--serif);font-size:72px;font-weight:300;line-height:1;
  letter-spacing:3px;color:var(--paper);
  text-shadow:0 0 40px rgba(212,165,116,.3);
  margin-bottom:16px;font-style:italic}
.title-sub{font-family:var(--serif);font-size:18px;color:var(--gold);
  letter-spacing:10px;text-transform:uppercase;opacity:.8;margin-bottom:36px}
.title-div{display:flex;align-items:center;justify-content:center;
  gap:14px;margin:20px 0;opacity:.6}
.title-div::before,.title-div::after{content:'';width:70px;height:1px;
  background:linear-gradient(90deg,transparent,var(--gold),transparent)}
.diamond{width:6px;height:6px;background:var(--gold);transform:rotate(45deg)}

.btn{position:relative;display:inline-flex;align-items:center;justify-content:center;
  gap:10px;padding:16px 40px;font-family:var(--sans);font-size:14px;
  font-weight:400;letter-spacing:3px;text-transform:uppercase;
  color:var(--paper);background:rgba(20,20,30,.6);
  border:1px solid rgba(212,165,116,.3);border-radius:0;cursor:pointer;
  transition:all .3s var(--ease);overflow:hidden;min-height:54px;
  backdrop-filter:blur(10px)}
.btn:hover{border-color:var(--gold);color:var(--gold-b);
  box-shadow:0 0 30px rgba(212,165,116,.3);transform:translateY(-2px)}
.btn:active{transform:translateY(0)}
.btn-primary{background:linear-gradient(135deg,rgba(212,165,116,.95),rgba(180,130,80,.95));
  color:#0a0a0f;border-color:var(--gold);font-weight:600}
.btn-primary:hover{background:linear-gradient(135deg,var(--gold-b),var(--gold));
  color:#0a0a0f;box-shadow:0 0 40px rgba(212,165,116,.5)}
.btn-danger{border-color:rgba(200,74,74,.5)}
.btn-danger:hover{border-color:var(--red);color:#ff8888}
.btn-lg{min-height:62px;padding:20px 48px;font-size:15px;letter-spacing:4px}
.menu-buttons{display:flex;flex-direction:column;gap:12px;width:100%;max-width:400px}
.screen-header{text-align:center;margin-bottom:20px}
.screen-header h2{font-family:var(--serif);font-size:36px;font-weight:300;
  color:var(--paper);letter-spacing:4px;font-style:italic;margin-bottom:10px}
.header-line{width:110px;height:1px;margin:0 auto;
  background:linear-gradient(90deg,transparent,var(--gold),transparent)}

#scr-game{justify-content:flex-end;padding:0 0 24px;
  background:linear-gradient(180deg,rgba(5,5,10,.4),rgba(5,5,10,.95))}
.topbar{position:absolute;top:0;left:0;right:0;padding:18px 28px;
  display:flex;justify-content:space-between;align-items:center;
  background:linear-gradient(180deg,rgba(5,5,10,.85),transparent);z-index:50}
.chapter-label{font-family:var(--serif);font-style:italic;font-size:15px;
  color:var(--gold);letter-spacing:2px;opacity:.9}
.topbar-btns{display:flex;gap:6px}
.icon-btn{width:38px;height:38px;display:flex;align-items:center;justify-content:center;
  background:rgba(20,20,30,.7);border:1px solid rgba(212,165,116,.2);
  color:var(--paper-d);font-size:14px;cursor:pointer;transition:all .3s var(--ease)}
.icon-btn:hover{color:var(--gold);border-color:var(--gold);background:rgba(212,165,116,.1)}

#characters{
  position:absolute;bottom:220px;left:0;right:0;
  display:flex;justify-content:center;align-items:flex-end;
  pointer-events:none;z-index:8;
}

.char-photo{
  max-height:58vh;width:auto;max-width:340px;
  border-radius:6px;object-fit:cover;
  opacity:0;transform:translateY(20px) scale(0.98);
  transition:opacity .8s ease,transform .8s ease,filter .6s ease,box-shadow .6s ease;
  filter:grayscale(0.1) contrast(1.08) brightness(0.92) sepia(0.08)
    drop-shadow(0 20px 50px rgba(0,0,0,0.9));
  box-shadow:0 0 80px rgba(212,165,116,0.12),0 0 30px rgba(0,0,0,0.6);
}
.char-photo.loaded{opacity:1;transform:translateY(0) scale(1)}

.char-photo.romance{
  filter:grayscale(0) contrast(1.02) brightness(1.05) sepia(0.02)
    drop-shadow(0 0 40px rgba(232,160,192,0.5));
  box-shadow:0 0 80px rgba(232,160,192,0.35),0 0 40px rgba(0,0,0,0.5);
}

.char-photo.tense{
  filter:grayscale(0.2) contrast(1.15) brightness(0.85)
    drop-shadow(0 20px 50px rgba(0,0,0,0.95));
  box-shadow:0 0 80px rgba(200,74,74,0.25);
}

.char-photo.ghost{
  opacity:0.85;
  filter:grayscale(0.3) brightness(1.1) contrast(1.05) sepia(0.15)
    drop-shadow(0 0 40px rgba(160,208,255,0.8))
    drop-shadow(0 0 80px rgba(160,208,255,0.4));
  box-shadow:0 0 100px rgba(160,208,255,0.4),inset 0 0 60px rgba(160,208,255,0.2);
  animation:ghostPulse 4s ease-in-out infinite;
}
.char-photo.ghost.loaded{animation:ghostPulse 4s ease-in-out infinite,ghostFloat 6s ease-in-out infinite}
@keyframes ghostPulse{
  0%,100%{opacity:0.75;filter:grayscale(0.3) brightness(1.0) contrast(1.05) sepia(0.15) drop-shadow(0 0 40px rgba(160,208,255,0.6)) drop-shadow(0 0 80px rgba(160,208,255,0.3))}
  50%{opacity:0.95;filter:grayscale(0.3) brightness(1.15) contrast(1.05) sepia(0.15) drop-shadow(0 0 60px rgba(160,208,255,1.0)) drop-shadow(0 0 120px rgba(160,208,255,0.6))}
}
@keyframes ghostFloat{0%,100%{transform:translateY(0)}50%{transform:translateY(-8px)}}

.char-photo.hoseok{
  filter:grayscale(0.35) contrast(1.15) brightness(0.8) hue-rotate(-10deg)
    drop-shadow(0 20px 50px rgba(0,0,0,0.95));
  box-shadow:0 0 100px rgba(120,40,40,0.3),0 0 40px rgba(0,0,0,0.7);
}
.char-photo.hoseok.loaded{animation:hoseokPulse 3s ease-in-out infinite}
@keyframes hoseokPulse{
  0%,100%{box-shadow:0 0 100px rgba(120,40,40,0.25),0 0 40px rgba(0,0,0,0.7)}
  50%{box-shadow:0 0 140px rgba(160,50,50,0.45),0 0 40px rgba(0,0,0,0.7)}
}

.char-photo.david{
  filter:grayscale(0.2) contrast(1.2) brightness(0.75) sepia(0.15) hue-rotate(-15deg)
    drop-shadow(0 20px 50px rgba(0,0,0,0.98));
  box-shadow:0 0 120px rgba(160,20,20,0.4),0 0 40px rgba(0,0,0,0.8);
}
.char-photo.david.loaded{animation:davidPulse 2.5s ease-in-out infinite}
@keyframes davidPulse{
  0%,100%{box-shadow:0 0 120px rgba(160,20,20,0.35),0 0 40px rgba(0,0,0,0.8)}
  50%{box-shadow:0 0 180px rgba(200,30,30,0.65),0 0 40px rgba(0,0,0,0.8)}
}

.char-photo.minho{
  filter:grayscale(0) contrast(1.02) brightness(1.05) sepia(0.1)
    drop-shadow(0 20px 50px rgba(0,0,0,0.9));
  box-shadow:0 0 100px rgba(180,140,90,0.25),0 0 40px rgba(0,0,0,0.6);
}
.char-photo.minho.loaded{animation:softGlow 5s ease-in-out infinite}

.char-photo.sujin{
  filter:grayscale(0) contrast(1.02) brightness(1.08) sepia(0.08)
    drop-shadow(0 20px 50px rgba(0,0,0,0.85));
  box-shadow:0 0 100px rgba(220,160,120,0.25),0 0 40px rgba(0,0,0,0.5);
}
.char-photo.sujin.loaded{animation:softGlow 6s ease-in-out infinite}

.char-photo.hana{
  max-height:45vh;max-width:240px;
  filter:grayscale(0) contrast(1.02) brightness(1.15) sepia(0.05)
    drop-shadow(0 20px 50px rgba(0,0,0,0.7));
  box-shadow:0 0 80px rgba(232,180,200,0.4),0 0 30px rgba(0,0,0,0.4);
  border-radius:10px;
}
.char-photo.hana.loaded{animation:softGlow 5s ease-in-out infinite}

.char-photo.pak{
  filter:grayscale(0.4) contrast(1.1) brightness(0.9) hue-rotate(180deg)
    drop-shadow(0 20px 50px rgba(0,0,0,0.95));
  box-shadow:0 0 100px rgba(70,110,180,0.3),0 0 40px rgba(0,0,0,0.7);
}
.char-photo.pak.loaded{animation:pakGlow 4s ease-in-out infinite}
@keyframes pakGlow{
  0%,100%{box-shadow:0 0 100px rgba(70,110,180,0.25),0 0 40px rgba(0,0,0,0.7)}
  50%{box-shadow:0 0 130px rgba(100,150,220,0.4),0 0 40px rgba(0,0,0,0.7)}
}

.char-photo.chon{
  filter:grayscale(0.2) contrast(1.05) brightness(1) sepia(0.05) hue-rotate(-20deg)
    drop-shadow(0 20px 50px rgba(0,0,0,0.85));
  box-shadow:0 0 90px rgba(150,120,180,0.25),0 0 40px rgba(0,0,0,0.6);
}
.char-photo.chon.loaded{animation:softGlow 7s ease-in-out infinite}

.char-photo.jun{
  filter:grayscale(0.85) contrast(1.15) brightness(0.75)
    drop-shadow(0 20px 50px rgba(0,0,0,0.98));
  box-shadow:0 0 100px rgba(80,80,80,0.3),0 0 40px rgba(0,0,0,0.8);
}
.char-photo.jun.loaded{animation:junPulse 3s ease-in-out infinite}
@keyframes junPulse{
  0%,100%{box-shadow:0 0 100px rgba(80,80,80,0.25),0 0 40px rgba(0,0,0,0.8)}
  50%{box-shadow:0 0 140px rgba(120,120,120,0.4),0 0 40px rgba(0,0,0,0.8)}
}

.char-photo.jiwon{
  filter:grayscale(0.5) contrast(0.95) brightness(0.9) sepia(0.1)
    drop-shadow(0 20px 50px rgba(0,0,0,0.9));
  box-shadow:0 0 80px rgba(150,140,120,0.2),0 0 40px rgba(0,0,0,0.6);
}

.char-photo.seri{
  filter:grayscale(0.15) contrast(1.2) brightness(0.85) sepia(0.1) hue-rotate(-20deg)
    drop-shadow(0 20px 50px rgba(0,0,0,0.98));
  box-shadow:0 0 120px rgba(140,20,60,0.35),0 0 40px rgba(0,0,0,0.8);
}
.char-photo.seri.loaded{animation:seriPulse 3s ease-in-out infinite}
@keyframes seriPulse{
  0%,100%{box-shadow:0 0 120px rgba(140,20,60,0.3),0 0 40px rgba(0,0,0,0.8)}
  50%{box-shadow:0 0 170px rgba(180,30,80,0.55),0 0 40px rgba(0,0,0,0.8)}
}

@keyframes softGlow{
  0%,100%{box-shadow:0 0 100px rgba(220,160,120,0.2),0 0 40px rgba(0,0,0,0.5)}
  50%{box-shadow:0 0 130px rgba(220,180,140,0.4),0 0 40px rgba(0,0,0,0.5)}
}

.char-svg{max-height:58vh;width:auto;opacity:0;transition:opacity .6s}
.char-svg.loaded{opacity:1}

.dialogue{position:relative;max-width:860px;width:calc(100% - 60px);
  background:linear-gradient(180deg,rgba(15,15,25,.92),rgba(10,10,18,.96));
  border:1px solid rgba(212,165,116,.25);padding:28px 44px;
  backdrop-filter:blur(20px);box-shadow:0 20px 60px rgba(0,0,0,.7);margin-bottom:14px}
.dialogue::before,.dialogue::after{content:'';position:absolute;
  width:18px;height:18px;border:1px solid var(--gold);opacity:.5}
.dialogue::before{top:-1px;left:-1px;border-right:none;border-bottom:none}
.dialogue::after{bottom:-1px;right:-1px;border-left:none;border-top:none}
.speaker-name{font-family:var(--sans);font-size:11px;letter-spacing:5px;
  text-transform:uppercase;color:var(--gold);margin-bottom:12px;
  display:flex;align-items:center;gap:10px}
.speaker-name::before{content:'';width:20px;height:1px;background:var(--gold)}
.dialogue-text{font-family:var(--serif);font-size:23px;line-height:1.5;
  color:var(--paper);font-weight:300;min-height:64px}
.dialogue-text.narr{font-style:italic;color:var(--paper-d)}
.continue-hint{position:absolute;bottom:12px;right:22px;font-size:10px;
  letter-spacing:3px;text-transform:uppercase;color:var(--gold);
  opacity:.5;animation:pulse 2.4s ease-in-out infinite}
@keyframes pulse{0%,100%{opacity:.3}50%{opacity:.9}}

.choices-list{display:flex;flex-direction:column;gap:10px;
  max-width:860px;width:calc(100% - 60px)}
.choice{position:relative;display:flex;align-items:center;gap:14px;
  padding:14px 22px;background:rgba(15,15,25,.75);
  border:1px solid rgba(212,165,116,.15);border-left:2px solid var(--gold-d);
  color:var(--paper);font-family:var(--sans);font-size:14px;text-align:left;
  cursor:pointer;transition:all .3s var(--ease);backdrop-filter:blur(10px);font-weight:300}
.choice:hover{background:rgba(30,25,40,.92);border-left-color:var(--gold);
  transform:translateX(6px);box-shadow:-6px 0 25px rgba(212,165,116,.15)}
.choice.dialog{border-left-color:var(--blue)}
.choice.action{border-left-color:var(--red)}
.choice.romance{border-left-color:var(--pink)}
.choice.investigate{border-left-color:var(--green)}

.settings-panel{background:rgba(15,15,25,.8);border:1px solid rgba(212,165,116,.2);
  padding:8px 28px;width:100%;max-width:560px;backdrop-filter:blur(20px)}
.settings-row{display:flex;align-items:center;justify-content:space-between;
  padding:16px 0;border-bottom:1px solid rgba(212,165,116,.08);gap:20px}
.settings-row:last-child{border-bottom:none}
.settings-label{font-size:13px;color:var(--paper);letter-spacing:1px;flex:1}
.toggle{position:relative;width:48px;height:26px;background:rgba(20,20,30,.9);
  border:1px solid rgba(212,165,116,.2);border-radius:13px;cursor:pointer;
  transition:all .3s var(--ease);flex-shrink:0}
.toggle::after{content:'';position:absolute;top:2px;left:2px;
  width:20px;height:20px;background:var(--paper-d);border-radius:50%;
  transition:all .3s var(--ease)}
.toggle.active{background:rgba(212,165,116,.15);border-color:var(--gold)}
.toggle.active::after{left:24px;background:var(--gold)}

.modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,.85);
  backdrop-filter:blur(8px);display:flex;align-items:center;justify-content:center;
  z-index:1000;opacity:0;pointer-events:none;transition:opacity .3s}
.modal-overlay.active{opacity:1;pointer-events:all}
.modal{background:linear-gradient(180deg,rgba(20,20,30,.98),rgba(10,10,18,.98));
  border:1px solid var(--gold);padding:36px 44px;max-width:440px;width:90%;
  text-align:center;box-shadow:0 30px 80px rgba(0,0,0,.8);
  transform:scale(.9);transition:transform .3s}
.modal-overlay.active .modal{transform:scale(1)}
.modal h3{font-family:var(--serif);font-size:24px;font-style:italic;
  color:var(--gold);margin-bottom:12px;font-weight:400}
.modal p{font-size:13px;color:var(--paper-d);line-height:1.7;margin-bottom:24px}
.modal-actions{display:flex;gap:10px;justify-content:center}
.modal-actions .btn{min-width:120px;padding:12px 22px;min-height:42px;font-size:12px}

#toast{position:fixed;bottom:30px;left:50%;transform:translateX(-50%) translateY(20px);
  background:rgba(20,20,30,.95);border:1px solid var(--gold);color:var(--paper);
  padding:12px 26px;font-size:12px;letter-spacing:2px;opacity:0;pointer-events:none;
  transition:all .3s;z-index:2000;backdrop-filter:blur(20px)}
#toast.active{opacity:1;transform:translateX(-50%) translateY(0)}

@media(max-width:700px){
  h1.main{font-size:42px}
  .title-frame{padding:36px 24px}
  .dialogue{padding:16px 18px;width:calc(100% - 24px)}
  .dialogue-text{font-size:16px;min-height:50px}
  .choice{padding:10px 14px;font-size:12px}
  .choices-list{width:calc(100% - 24px)}
  .btn{padding:12px 22px;min-height:44px;font-size:12px;letter-spacing:2px}
  .btn-lg{min-height:50px;padding:14px 26px;font-size:13px}
  .topbar{padding:10px 14px}
  .icon-btn{width:34px;height:34px;font-size:12px}
  .chapter-label{font-size:11px}
  .speaker-name{font-size:9px;letter-spacing:3px}
  .char-photo{max-height:32vh;max-width:180px}
  .char-photo.hana{max-height:28vh;max-width:160px}
  .char-svg{max-height:32vh}
  #characters{bottom:170px}
}
</style>
</head>
<body>
<div id="app">
  <div id="rain"></div>

  <div class="screen active" id="scr-title">
    <div class="title-frame">
      <div class="title-orn">Визуальная новелла · 31 глава</div>
      <h1 class="main">Собака,<br>которая не лает</h1>
      <div class="title-div"><span class="diamond"></span></div>
      <div class="title-sub">история Миры</div>
      <button class="btn btn-primary btn-lg" style="margin-top:20px" onclick="showScreen('scr-menu')">Начать</button>
    </div>
  </div>

  <div class="screen" id="scr-menu">
    <div class="screen-header"><h2>Главное меню</h2><div class="header-line"></div></div>
    <div class="menu-buttons">
      <button class="btn btn-primary btn-lg" onclick="newGame()">Новая игра</button>
      <button class="btn btn-lg" onclick="continueGame()">Продолжить</button>
      <button class="btn btn-lg" onclick="showScreen('scr-settings')">Настройки</button>
      <button class="btn btn-danger btn-lg" onclick="confirmAction('Выход','Вернуться на титульный экран?',function(){showScreen('scr-title')})">Выход</button>
    </div>
  </div>

  <div class="screen" id="scr-game">
    <div class="topbar">
      <div class="chapter-label" id="ch-label">Глава I</div>
      <div class="topbar-btns">
        <button class="icon-btn" onclick="showStats()" title="Параметры">♡</button>
        <button class="icon-btn" onclick="saveGame()" title="Сохранить">💾</button>
        <button class="icon-btn" onclick="exitToMenu()" title="Меню">✕</button>
      </div>
    </div>
    <div id="characters"></div>
    <div class="dialogue">
      <div class="speaker-name" id="speaker"></div>
      <div class="dialogue-text" id="dialogue-text"></div>
      <div class="continue-hint" id="hint">▼ далее</div>
    </div>
    <div class="choices-list" id="choices"></div>
  </div>

  <div class="screen" id="scr-settings">
    <div class="screen-header"><h2>Настройки</h2><div class="header-line"></div></div>
    <div class="settings-panel">
      <div class="settings-row"><span class="settings-label">Авточтение</span>
        <div class="toggle" onclick="this.classList.toggle('active')"></div></div>
      <div class="settings-row"><span class="settings-label">Пропуск прочитанного</span>
        <div class="toggle active" onclick="this.classList.toggle('active')"></div></div>
      <div class="settings-row"><span class="settings-label">Звук</span>
        <div class="toggle active" onclick="this.classList.toggle('active')"></div></div>
    </div>
    <button class="btn btn-lg" style="margin-top:20px" onclick="showScreen('scr-menu')">Назад</button>
  </div>
</div>

<div class="modal-overlay" id="modal">
  <div class="modal">
    <h3 id="modal-title">Подтверждение</h3>
    <p id="modal-text">Вы уверены?</p>
    <div class="modal-actions">
      <button class="btn" onclick="closeModal()">Отмена</button>
      <button class="btn btn-primary" onclick="confirmModal()">Да</button>
    </div>
  </div>
</div>
<div id="toast"></div>

<script>
/* ============================================================
   ФОТО ВСЕХ 13 ПЕРСОНАЖЕЙ (с цепочкой источников)
   ============================================================ */
var CHARS = {
  yungi: {
    name: 'Юнги',
    images: [
      { emotion:'calm', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/cb/55/4d/cb554daa1cd082c31d24ebbb1e2fd13a.jpg',
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=800&q=80'
      ]},
      { emotion:'emotional', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/7b/16/d8/7b16d8b6061d2146bfdbcabf5228cc4f.jpg',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800&q=80'
      ]},
      { emotion:'tense', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/cb/55/4d/cb554daa1cd082c31d24ebbb1e2fd13a.jpg',
        'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><ellipse cx="200" cy="270" rx="85" ry="105" fill="#d8c4b0"/><path d="M115 230 Q115 130 200 120 Q285 130 285 230 Q280 180 250 160 Q230 200 200 195 Q170 200 150 160 Q120 180 115 230 Z" fill="#1a1a24"/><ellipse cx="170" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="10" ry="6" fill="#1a1a24"/><line x1="185" y1="330" x2="215" y2="330" stroke="#6a5040" stroke-width="2"/></svg>'
  },
  mira: {
    name: 'Мира',
    images: [
      { emotion:'calm', sources:[
        'https://wsrv.nl/?url=images-s.kinorium.com/movie/shot/10674070/w1500_53445855.jpg',
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=800&q=80'
      ]},
      { emotion:'portrait', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/originals/e3/92/91/e3929126c146fb3cb0b840740363a8e6.jpg',
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=800&q=80'
      ]},
      { emotion:'emotional', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/originals/64/1d/b0/641db0d0de4ef7044b46fa27706c8fdd.jpg',
        'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><ellipse cx="200" cy="270" rx="85" ry="105" fill="#f0dcc8"/><path d="M115 230 Q110 120 200 110 Q290 120 285 230 Q290 320 300 400 Q280 380 270 340 Q260 300 265 250 Q250 180 200 175 Q150 180 135 250 Q140 300 130 340 Q120 380 100 400 Q110 320 115 230 Z" fill="#5a3a2a"/><ellipse cx="170" cy="275" rx="11" ry="7" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="11" ry="7" fill="#1a1a24"/><path d="M185 332 Q200 340 215 332" stroke="#8a5a4a" stroke-width="2" fill="none"/></svg>'
  },
  soyeon: {
    name: 'Соён',
    images: [
      { emotion:'portrait', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/originals/4f/95/14/4f95149c3e0702374b91265055bdd163.jpg',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=800&q=80'
      ]},
      { emotion:'soft', sources:[
        'https://wsrv.nl/?url=is1-ssl.mzstatic.com/image/thumb/tUdTPFnWRI0tJPNbXUSc0g/1200x675.jpg',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=800&q=80'
      ]},
      { emotion:'emotional', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/originals/4f/95/14/4f95149c3e0702374b91265055bdd163.jpg',
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600" style="filter:drop-shadow(0 0 40px rgba(150,200,255,.6))"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#f0e0d0" opacity="0.55"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#fff" opacity="0.7"/><path d="M115 230 Q110 120 200 110 Q290 120 285 230 Q290 320 300 400 Q280 380 270 340 Q260 300 265 250 Q250 180 200 175 Q150 180 135 250 Q140 300 130 340 Q120 380 100 400 Q110 320 115 230 Z" fill="#4a3020" opacity="0.6"/><ellipse cx="170" cy="275" rx="10" ry="7" fill="#fff"/><ellipse cx="230" cy="275" rx="10" ry="7" fill="#fff"/></svg>'
  },
  hoseok: {
    name: 'Хосок',
    images: [
      { emotion:'calm', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/89/72/cf/8972cf0ea35a7ae4117a6ff3cb759f6b.jpg',
        'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=800&q=80'
      ]},
      { emotion:'portrait', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/89/72/cf/8972cf0ea35a7ae4117a6ff3cb759f6b.jpg',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800&q=80'
      ]},
      { emotion:'tense', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/89/72/cf/8972cf0ea35a7ae4117a6ff3cb759f6b.jpg',
        'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M40 600 Q40 400 110 370 L290 370 Q360 400 360 600 Z" fill="#2a2a30"/><path d="M190 380 L200 420 L210 380 L205 450 L195 450 Z" fill="#6a1a1a"/><rect x="175" y="340" width="50" height="50" fill="#a89480"/><ellipse cx="200" cy="260" rx="90" ry="110" fill="#c8b4a0"/><path d="M110 220 Q110 110 200 100 Q290 110 290 220 Q280 170 240 150 Q200 140 160 150 Q120 170 110 220 Z" fill="#c0c0c0"/><ellipse cx="170" cy="265" rx="8" ry="5" fill="#1a1a24"/><ellipse cx="230" cy="265" rx="8" ry="5" fill="#1a1a24"/><line x1="180" y1="325" x2="220" y2="325" stroke="#5a4030" stroke-width="2"/></svg>'
  },
  david: {
    name: 'Кан Дэвид',
    images: [
      { emotion:'portrait', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/c5/80/ca/c580ca8f64212ee295074da8ccc8ab82.jpg',
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=800&q=80'
      ]},
      { emotion:'smile', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/e5/7d/61/e57d61bd374b211cb1e015dc39960b62.jpg',
        'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=800&q=80'
      ]},
      { emotion:'tense', sources:[
        'https://wsrv.nl/?url=i.pinimg.com/736x/c5/80/ca/c580ca8f64212ee295074da8ccc8ab82.jpg',
        'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#1a0a0a"/><rect x="175" y="340" width="50" height="60" fill="#b8a490"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#d8c4b0"/><path d="M115 230 Q115 130 200 120 Q285 130 285 230 Q280 180 250 160 Q230 200 200 195 Q170 200 150 160 Q120 180 115 230 Z" fill="#0a0a0a"/><ellipse cx="170" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="170" cy="275" rx="4" ry="4" fill="#8a1a1a"/><ellipse cx="230" cy="275" rx="4" ry="4" fill="#8a1a1a"/><path d="M175 330 Q200 345 225 330" stroke="#6a1a1a" stroke-width="2.5" fill="none"/></svg>'
  },
  minho: {
    name: 'Ли Минхо',
    images: [
      { emotion:'portrait', sources:[
        'https://wsrv.nl/?url=static.wikia.nocookie.net/kpop/images/4/48/SHINee_Minho_2022_Winter_SMTOWN_SMCU_Palace_concept_photo_3.png/revision/latest%3Fcb%3D20230104080924%26path-prefix%3Dru',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800&q=80'
      ]},
      { emotion:'calm', sources:[
        'https://wsrv.nl/?url=static.wikia.nocookie.net/kpop/images/4/48/SHINee_Minho_2022_Winter_SMTOWN_SMCU_Palace_concept_photo_3.png/revision/latest%3Fcb%3D20230104080924%26path-prefix%3Dru',
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=800&q=80'
      ]},
      { emotion:'smile', sources:[
        'https://wsrv.nl/?url=static.wikia.nocookie.net/kpop/images/4/48/SHINee_Minho_2022_Winter_SMTOWN_SMCU_Palace_concept_photo_3.png/revision/latest%3Fcb%3D20230104080924%26path-prefix%3Dru',
        'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#2a2030"/><rect x="175" y="340" width="50" height="60" fill="#c8b4a0"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#e0ccb8"/><path d="M115 230 Q115 130 200 120 Q285 130 285 230 Q280 180 250 160 Q230 200 200 195 Q170 200 150 160 Q120 180 115 230 Z" fill="#3a2a20"/><ellipse cx="170" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="10" ry="6" fill="#1a1a24"/><path d="M180 332 Q200 342 220 332" stroke="#8a5a4a" stroke-width="2" fill="none"/></svg>'
  },
  sujin: {
    name: 'Ким Суджин',
    images: [
      { emotion:'warm', sources:[
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=800&q=80',
        'https://wsrv.nl/?url=i.pinimg.com/originals/e3/92/91/e3929126c146fb3cb0b840740363a8e6.jpg'
      ]},
      { emotion:'calm', sources:[
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800&q=80',
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#3a2a20"/><rect x="175" y="340" width="50" height="60" fill="#e0ccb8"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#f0dcc8"/><path d="M115 230 Q110 140 200 130 Q290 140 285 230 Q290 320 300 380 Q280 360 270 320 Q260 280 265 240 Q250 180 200 175 Q150 180 135 240 Q140 280 130 320 Q120 360 100 380 Q110 320 115 230 Z" fill="#6a4a30"/><ellipse cx="170" cy="275" rx="11" ry="7" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="11" ry="7" fill="#1a1a24"/><path d="M180 330 Q200 340 220 330" stroke="#8a5a4a" stroke-width="2" fill="none"/></svg>'
  },
  hana: {
    name: 'Ли Хана',
    images: [
      { emotion:'smile', sources:[
        'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=600&q=80',
        'https://images.unsplash.com/photo-1519345182560-3f2917c472ef?w=600&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="280" height="420" viewBox="0 0 300 500"><ellipse cx="150" cy="240" rx="70" ry="85" fill="#f0dcc8"/><path d="M80 200 Q80 120 150 110 Q220 120 220 200 Q215 170 195 155 Q175 195 150 190 Q125 195 105 155 Q85 170 80 200 Z" fill="#5a3a2a"/><ellipse cx="125" cy="245" rx="9" ry="6" fill="#1a1a24"/><ellipse cx="175" cy="245" rx="9" ry="6" fill="#1a1a24"/><path d="M125 290 Q150 305 175 290" stroke="#8a5a4a" stroke-width="2" fill="none"/><circle cx="95" cy="260" r="12" fill="#e8a0b8" opacity="0.4"/><circle cx="205" cy="260" r="12" fill="#e8a0b8" opacity="0.4"/></svg>'
  },
  pak: {
    name: 'Детектив Пак',
    images: [
      { emotion:'portrait', sources:[
        'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=800&q=80',
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=800&q=80'
      ]},
      { emotion:'tense', sources:[
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=800&q=80',
        'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#2a2a35"/><rect x="175" y="340" width="50" height="60" fill="#d8c4b0"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#e8d4c0"/><path d="M115 230 Q110 130 200 120 Q290 130 285 230 Q280 180 250 165 Q230 200 200 195 Q170 200 150 165 Q120 180 115 230 Z" fill="#3a3030"/><ellipse cx="170" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="10" ry="6" fill="#1a1a24"/><line x1="180" y1="330" x2="220" y2="330" stroke="#6a5040" stroke-width="2"/></svg>'
  },
  chon: {
    name: 'Доктор Чон',
    images: [
      { emotion:'warm', sources:[
        'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=800&q=80',
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#3a3040"/><rect x="175" y="340" width="50" height="60" fill="#d8c4b0"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#ecd8c4"/><path d="M115 230 Q110 130 200 120 Q290 130 285 230 Q280 180 250 165 Q230 200 200 195 Q170 200 150 165 Q120 180 115 230 Z" fill="#a0a0a0"/><ellipse cx="170" cy="275" rx="10" ry="6" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="10" ry="6" fill="#1a1a24"/><path d="M180 330 Q200 340 220 330" stroke="#8a5a4a" stroke-width="2" fill="none"/></svg>'
  },
  jun: {
    name: 'Чой Джун',
    images: [
      { emotion:'portrait', sources:[
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=800&q=80',
        'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=800&q=80'
      ]},
      { emotion:'tense', sources:[
        'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=800&q=80',
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M40 600 Q40 400 110 370 L290 370 Q360 400 360 600 Z" fill="#1a1a1a"/><rect x="175" y="340" width="50" height="50" fill="#b8a490"/><ellipse cx="200" cy="260" rx="90" ry="110" fill="#c8b4a0"/><ellipse cx="170" cy="265" rx="8" ry="5" fill="#1a1a24"/><ellipse cx="230" cy="265" rx="8" ry="5" fill="#1a1a24"/><line x1="180" y1="325" x2="220" y2="325" stroke="#5a4030" stroke-width="2.5"/></svg>'
  },
  jiwon: {
    name: 'Хан Дживон',
    images: [
      { emotion:'nervous', sources:[
        'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=800&q=80',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#2a2530"/><rect x="175" y="340" width="50" height="60" fill="#d8c4b0"/><ellipse cx="200" cy="270" rx="80" ry="100" fill="#e0ccb8"/><path d="M115 230 Q115 130 200 120 Q285 130 285 230 Q280 180 250 160 Q230 200 200 195 Q170 200 150 160 Q120 180 115 230 Z" fill="#2a2015"/><rect x="150" y="260" width="45" height="30" rx="6" fill="none" stroke="#3a3a45" stroke-width="2"/><rect x="205" y="260" width="45" height="30" rx="6" fill="none" stroke="#3a3a45" stroke-width="2"/><line x1="195" y1="275" x2="205" y2="275" stroke="#3a3a45" stroke-width="2"/><ellipse cx="170" cy="278" rx="8" ry="5" fill="#1a1a24"/><ellipse cx="230" cy="278" rx="8" ry="5" fill="#1a1a24"/></svg>'
  },
  seri: {
    name: 'Кан Сери',
    images: [
      { emotion:'sharp', sources:[
        'https://images.unsplash.com/photo-1499996860823-5214fcc65f8f?w=800&q=80',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=800&q=80'
      ]},
      { emotion:'calm', sources:[
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=800&q=80',
        'https://images.unsplash.com/photo-1499996860823-5214fcc65f8f?w=800&q=80'
      ]}
    ],
    fallbackSvg: '<svg class="char-svg" width="340" height="520" viewBox="0 0 400 600"><path d="M50 600 Q50 420 120 380 L280 380 Q350 420 350 600 Z" fill="#1a0a15"/><path d="M180 380 L200 450 L220 380" stroke="#3a1a25" stroke-width="2" fill="none"/><rect x="175" y="340" width="50" height="60" fill="#d8c4b0"/><ellipse cx="200" cy="270" rx="85" ry="105" fill="#f0dcc8"/><path d="M115 230 Q110 130 200 120 Q290 130 285 230 Q290 340 300 410 Q280 390 270 350 Q260 300 265 250 Q250 180 200 175 Q150 180 135 250 Q140 300 130 350 Q120 390 100 410 Q110 340 115 230 Z" fill="#1a0a15"/><ellipse cx="170" cy="275" rx="11" ry="7" fill="#1a1a24"/><ellipse cx="230" cy="275" rx="11" ry="7" fill="#1a1a24"/><ellipse cx="170" cy="275" rx="5" ry="5" fill="#8a2a4a"/><ellipse cx="230" cy="275" rx="5" ry="5" fill="#8a2a4a"/><path d="M180 335 L200 340 L220 335" stroke="#8a2a4a" stroke-width="2" fill="none"/></svg>'
  }
};

/* ============================================================
   РЕНДЕР ПЕРСОНАЖА (с цепочкой источников)
   ============================================================ */
function renderCharacter(charKey, opts){
  opts = opts || {};
  var box = document.getElementById('characters');
  if(!box) return;

  var char = CHARS[charKey];
  if(!char){ box.innerHTML = ''; return; }

  var key = charKey + '_' + (opts.emotion || 'calm') +
            (opts.romance?'_r':'') + (opts.tense?'_t':'') + (opts.ghost?'_g':'');
  if(box.dataset.currentKey === key) return;
  box.dataset.currentKey = key;

  box.innerHTML = '';

  function showFallback(){
    box.innerHTML = char.fallbackSvg || '';
    var svg = box.querySelector('.char-svg');
    if(svg) requestAnimationFrame(function(){ svg.classList.add('loaded'); });
  }

  if(char.images && char.images.length){
    var imgData = null;
    for(var i=0;i<char.images.length;i++){
      if(char.images[i].emotion === opts.emotion){ imgData = char.images[i]; break; }
    }
    if(!imgData) imgData = char.images[0];

    var sources = imgData.sources || (imgData.src ? [imgData.src] : []);
    if(!sources.length){ showFallback(); return; }

    tryLoadImage(sources, 0, function(successSrc){
      var img = document.createElement('img');
      img.className = 'char-photo';
      if(opts.romance) img.classList.add('romance');
      if(opts.tense) img.classList.add('tense');
      if(opts.ghost) img.classList.add('ghost');
      if(charKey === 'hoseok') img.classList.add('hoseok');
      if(charKey === 'david') img.classList.add('david');
      if(charKey === 'minho') img.classList.add('minho');
      if(charKey === 'sujin') img.classList.add('sujin');
      if(charKey === 'hana') img.classList.add('hana');
      if(charKey === 'pak') img.classList.add('pak');
      if(charKey === 'chon') img.classList.add('chon');
      if(charKey === 'jun') img.classList.add('jun');
      if(charKey === 'jiwon') img.classList.add('jiwon');
      if(charKey === 'seri') img.classList.add('seri');
      img.alt = char.name;
      img.src = successSrc;
      img.onload = function(){ requestAnimationFrame(function(){ img.classList.add('loaded'); }); };
      img.onerror = showFallback;
      box.appendChild(img);
    }, showFallback);
  } else {
    showFallback();
  }
}

/* Пробует источники по очереди, 4 сек на каждый */
function tryLoadImage(sources, index, onSuccess, onFail){
  if(index >= sources.length){ onFail(); return; }
  var test = new Image();
  var settled = false;
  var timeout = setTimeout(function(){
    if(settled) return;
    settled = true;
    test.onload = test.onerror = null;
    tryLoadImage(sources, index + 1, onSuccess, onFail);
  }, 4000);
  test.onload = function(){
    if(settled) return;
    settled = true;
    clearTimeout(timeout);
    onSuccess(sources[index]);
  };
  test.onerror = function(){
    if(settled) return;
    settled = true;
    clearTimeout(timeout);
    tryLoadImage(sources, index + 1, onSuccess, onFail);
  };
  test.src = sources[index];
}

function clearCharacter(){
  var box = document.getElementById('characters');
  if(box){ box.innerHTML = ''; box.dataset.currentKey = ''; }
}

/* ============================================================
   СОСТОЯНИЕ
   ============================================================ */
var state = {
  ch: 0, line: 0,
  params: { dm:20, dy:15, rom:0, ss:10, ty:60 }
};
var typing = false;
var typeTimer = null;
var currentText = '';

/* ============================================================
   31 ГЛАВА
   ============================================================ */
var chapters = [
{
  t:"Глава I · Дело закрыто", bg:"rain",
  l:[
    ["Нарратор","Девять лет, четыре месяца и одиннадцать дней. Столько прошло с тех пор, как моя сестра исчезла."],
    ["Нарратор","Я стояла у окна клиники и смотрела на дождь. Как тогда, когда дело закрыли. «Сбежала». Так написали."],
    ["Мира","«Сбежала...» — я произнесла это вслух. В тысячный раз. И в тысячный раз не поверила."],
    ["Нарратор","Соён не сбежала бы. Она была упрямой. Слишком упрямой для этого мира."],
    ["Нарратор","Имя всплыло в деле три года назад. Мин Юнги. «Чистильщик» клана Чхве. Первое дело — моя сестра."],
    ["Мира","«Я найду тебя. И ты ответишь за всё»."]
  ],
  c:{q:"Что чувствует Мира?",o:[
    ["Гнев. Он умрёт.","action",{dm:-5,ty:+10}],
    ["Печаль. Она должна узнать правду.","investigate",{dm:+5,ss:+5}],
    ["Странное спокойствие.","romance",{dm:+10,rom:+5}]
  ]}
},
{
  t:"Глава II · Рекомендация", bg:"rain",
  l:[
    ["Нарратор","Три года я готовилась. Изучала клан. Внедрялась в окружение через пациентов."],
    ["Нарратор","Один старый бухгалтер обмолвился: «Мин Юнги начал сбоить. Босс ищет ему голову. Тихую. Которая не задаёт вопросов»."],
    ["Мира","«Я знаю такую голову», — сказала я. И улыбнулась так, чтобы он не заметил, как дрожат руки."],
    ["Нарратор","Через месяц позвонили. Сухой голос: «Доктор Ким? У нас пациент. Особый. Готовы?»"],
    ["Мира","«Всегда готова»."]
  ]
},
{
  t:"Глава III · Первая встреча", bg:"clinic",
  l:[
    ["Нарратор","Он вошёл ровно в назначенное время. Ни минутой раньше. Ни минутой позже."],
    ["Юнги","«Вы меня знаете?»"],
    ["Мира","«Я знаю многих. Это моя работа»."],
    ["Юнги","«Мне сказали, вы не задаёте вопросов»."],
    ["Мира","«Я задаю. Но только те, на которые хочу услышать ответ»."],
    ["Нарратор","Он едва улыбнулся. Уголком губ. И я почувствовала что-то странное. Не ненависть. Что-то другое."]
  ],
  c:{q:"Как Мира ведёт себя?",o:[
    ["Холодно. Держать дистанцию.","investigate",{dm:-5,rom:-5}],
    ["С лёгкой насмешкой.","dialog",{dm:+5,rom:+5}],
    ["С искренним сочувствием.","romance",{dm:+10,rom:+10}]
  ]}
},
{
  t:"Глава IV · Визит Хосока", bg:"clinic",
  l:[
    ["Нарратор","Он пришёл без предупреждения. Седой. В дорогом костюме. С холодными глазами."],
    ["Хосок","«Доктор Ким. Наслышан. Вы лечите нашего Юнги? Или ломаете?»"],
    ["Мира","«Лечу. Он — сложный пациент»."],
    ["Хосок","«Сложный — это мягко. Он стал сбоить. Если сломается — я найду другого. Понимаете?»"],
    ["Мира","«Понимаю»."],
    ["Нарратор","Он улыбнулся. Улыбкой, от которой стыла кровь."],
    ["Хосок","«Тогда работайте. И помните: вы — не единственный врач в городе»."]
  ],
  c:{q:"Что Мира чувствует?",o:[
    ["Страх. Он опасен.","investigate",{dm:+5,ty:-5}],
    ["Гнев.","action",{dm:+5,ty:+5}],
    ["Холодный расчёт.","dialog",{dm:+10,ss:+5}]
  ]}
},
{
  t:"Глава V · Голос", bg:"clinic",
  l:[
    ["Юнги","«Голос. Женский. Он не умолкает неделю. Говорит со мной. Знает меня. Я её не знаю»."],
    ["Нарратор","Сердце остановилось. На один удар. Потом снова."],
    ["Мира","«Опишите голос»."],
    ["Юнги","«Молодой. Тихий. Не злой. Скорее... печальный. Она не пугает меня. Она просто рядом»."],
    ["Нарратор","Соён. Это была Соён. Я знала. Чувствовала каждой клеткой."],
    ["Нарратор","Она была здесь. В его голове. А он не понимал, кого убил девять лет назад."]
  ],
  c:{q:"Что Мира делает?",o:[
    ["Скрыть эмоции.","investigate",{dm:+5,ss:+5}],
    ["Спросить, помнит ли он.","action",{dm:-5,ty:+10,ss:+5}],
    ["«Возможно, это ваша совесть».","romance",{dm:+10,rom:+5,ss:+5}]
  ]}
},
{
  t:"Глава VI · Дневник сестры", bg:"apartment",
  l:[
    ["Нарратор","Вечером я достала коробку. Ту самую, которую не открывала три года."],
    ["Нарратор","Внутри — дневник Соён. Её почерк — быстрый, с завитушками."],
    ["Мира","«Двенадцатое марта. Познакомилась с удивительным человеком. Мин Юнги. Он молчит больше, чем говорит»."],
    ["Мира","«Второе апреля. Я видела, как он выходил из машины Хосока. Он не был просто «молчаливым парнем». Но я не испугалась»."],
    ["Нарратор","Она его любила. Моя сестра. Влюбилась в убийцу за неделю до смерти."]
  ],
  c:{q:"Что Мира чувствует?",o:[
    ["Гнев: «Он умрёт».","action",{dm:-10,ty:+15}],
    ["Печаль: «Я найду покой».","romance",{dm:+5,rom:+5,ss:+10}],
    ["Сомнение: «А был ли он виноват?»","investigate",{dm:+10,ss:+5}]
  ]}
},
{
  t:"Глава VII · Первый сеанс", bg:"clinic",
  l:[
    ["Мира","«Когда вы впервые услышали голос?»"],
    ["Юнги","«Неделю назад. После... работы»."],
    ["Мира","«Опишите ту ночь»."],
    ["Юнги","«Я убил человека. Такого же возраста, как она. Такие же волосы. То же пальто. Бежевое»."],
    ["Нарратор","Он даже не подозревал, насколько точно это описание совпадало с Соён."],
    ["Юнги","«Я не смотрел на лицо. Но потом... в отражении витрины. Мне показалось, что это она»."],
    ["Мира","«Похоронили?»"],
    ["Юнги","«Да. Я убил её. Случайно. Я не знал, что она там»."]
  ],
  c:{q:"Как Мира реагирует?",o:[
    ["«Ты убил её. Не оправдывайся».","action",{dm:-10,ty:+10}],
    ["«Расскажи всё. С самого начала».","investigate",{dm:+5,ss:+10}],
    ["Молча взять его за руку.","romance",{dm:+15,rom:+15}]
  ]}
},
{
  t:"Глава VIII · Рана", bg:"apartment",
  l:[
    ["Нарратор","Он пришёл в мою квартиру в час ночи. С окровавленным плечом и лицом, белым как мел."],
    ["Мира","«Ты с ума сошёл? Почему не в больницу?»"],
    ["Юнги","«В больнице — вопросы. У тебя — нет»."],
    ["Нарратор","Я усадила его на край ванны. Достала аптечку. Руки дрожали."],
    ["Мира","«Снимай рубашку»."],
    ["Нарратор","Он подчинился. И я увидела его тело. Всё в шрамах. Старых. Ножевых. Пулевых."],
    ["Мира","«Сколько тебе лет?»"],
    ["Юнги","«Двадцать девять»."],
    ["Мира","«А шрамов — как у старика»."],
    ["Нарратор","В какой-то момент наши лица оказались близко. Слишком близко."]
  ],
  c:{q:"Что Мира делает?",o:[
    ["Отстраниться.","investigate",{dm:-5,rom:-5}],
    ["Позволить ему коснуться щеки.","romance",{dm:+15,rom:+20}],
    ["Спросить, как он получил шрам.","dialog",{dm:+5,rom:+5}]
  ]}
},
{
  t:"Глава IX · Гипноз", bg:"clinic",
  l:[
    ["Нарратор","Я решилась на гипноз. Не как врач — как сестра. Я хотела услышать её."],
    ["Мира","«Закрой глаза. Слушай мой голос»."],
    ["Нарратор","Он заснул быстро. Слишком быстро."],
    ["Мира","«Голос. Ты слышишь его?»"],
    ["Нарратор","Тишина. Долгая. И потом — не его голос. Её."],
    ["Соён","«Мира... это ты?»"],
    ["Нарратор","Я упала на колени рядом с кушеткой. Слёзы текли по лицу."],
    ["Мира","«Соён... это я. Я здесь»."],
    ["Соён","«Ты нашла меня. Через него»."],
    ["Мира","«Он не знал. Прости»."],
    ["Соён","«Я знаю. Он носит мою смерть как крест. Он не чудовище, Мира»."]
  ],
  c:{q:"Что Мира говорит сестре?",o:[
    ["«Что мне делать?»","dialog",{ss:+10,rom:+5}],
    ["«Я убью его. За тебя».","action",{dm:-15,ty:+10}],
    ["«Я не могу его ненавидеть».","romance",{ss:+10,rom:+15}]
  ]}
},
{
  t:"Глава X · Дорога", bg:"rain",
  l:[
    ["Нарратор","Мы ехали в лес. Тот самый, где девять лет назад он закопал мою сестру."],
    ["Мира","«Ты помнишь, куда ехать?»"],
    ["Юнги","«Помню. Такое не забывается»."],
    ["Мира","«Расскажи о себе. Не о работе»."],
    ["Юнги","«Детдом. Улица. Клан. Дальше ты знаешь»."],
    ["Нарратор","Я протянула руку. Положила на его руку на рычаге передач. Он вздрогнул. Но не отстранился."],
    ["Мира","«Я тоже выросла одна. С сестрой. Потом... без неё»."]
  ],
  c:{q:"Продолжить разговор?",o:[
    ["Нет. Слишком рано.","investigate",{dm:-5}],
    ["Да. Он должен знать.","romance",{dm:+10,rom:+10,ss:+5}],
    ["Сменить тему.","dialog",{dm:+5,ty:-5}]
  ]}
},
{
  t:"Глава XI · Лес", bg:"forest",
  l:[
    ["Нарратор","Лес встретил нас тишиной. Слишком густой. Слишком тёмной."],
    ["Юнги","«Здесь. Где-то здесь»."],
    ["Юнги","«Я помню дуб. И ручей. Я шёл от ручья до поляны. Потом копал»."],
    ["Мира","«Покажи»."],
    ["Нарратор","Он привёл меня на поляну. Остановился. И вдруг упал на колени."],
    ["Нарратор","Мин Юнги. Человек, которого боялся весь город. Плакал на коленях в лесу."],
    ["Юнги","«Я помню её лицо, Мира. Я не должен был. Я не хотел»."],
    ["Нарратор","Я опустилась рядом. Обняла его. Просто обняла."],
    ["Мира","«Тише. Всё. Я здесь»."],
    ["Юнги","«Ты не должна меня жалеть. Я убийца»."],
    ["Мира","«Я знаю, кто ты. И всё равно здесь»."]
  ],
  c:{q:"Что делает Мира?",o:[
    ["Обнимает его.","romance",{dm:+15,rom:+20,ss:+5}],
    ["Отстраняется.","investigate",{dm:-10,rom:-5}],
    ["«Почему ты не сказал раньше?»","dialog",{dm:+5,ss:+5}]
  ]}
},
{
  t:"Глава XII · Кулон", bg:"forest",
  l:[
    ["Нарратор","Под гипнозом он вспомнил: на ней был кулон. Маленький. В форме полумесяца."],
    ["Нарратор","Я замерла. Кулон. Тот самый, который сейчас висел у меня на шее."],
    ["Мира","«Что с ним стало?»"],
    ["Юнги","«Я... забрал. По привычке. И выбросил в реку»."],
    ["Нарратор","Я носила его девять лет. Не зная, что он — с её шеи."],
    ["Мира","«Мы найдём его. В реке. И освободим её»."],
    ["Юнги","«Ты веришь в это?»"],
    ["Мира","«Я верю в то, что вижу. А я вижу её. В твоих глазах. Каждый раз»."]
  ],
  c:{q:"Как Мира реагирует?",o:[
    ["«Ты прав. Я не хочу сдавать тебя».","romance",{dm:+15,rom:+15}],
    ["«Не обольщайся».","dialog",{dm:+5,rom:+5}],
    ["Молча смотрит.","investigate",{dm:+5}]
  ]}
},
{
  t:"Глава XIII · Река", bg:"forest",
  l:[
    ["Нарратор","Водолаз нашёл его через час. Маленький серебряный полумесяц. Потемневший. Но целый."],
    ["Мира","«Это её. Это её кулон. Я носила его девять лет»."],
    ["Нарратор","Он обнял меня. Крепко."],
    ["Нарратор","Потом была засада. Люди Хосока. Перестрелка."],
    ["Нарратор","Он закрыл меня собой. Кровь потекла по рукаву."],
    ["Мира","«Юнги!»"],
    ["Нарратор","В машине он терял сознание. Бормотал что-то."],
    ["Юнги","«Соён... прости...»"],
    ["Нарратор","Я замерла. Он знал имя. Он помнил."]
  ],
  c:{q:"Что Мира делает?",o:[
    ["Везёт в больницу.","investigate",{dm:+5,ty:-5}],
    ["Везёт к себе.","romance",{dm:+15,rom:+15}],
    ["Держит его за руку.","dialog",{dm:+10,rom:+10}]
  ]}
},
{
  t:"Глава XIV · Имя", bg:"apartment",
  l:[
    ["Нарратор","Он пришёл в себя на моём диване. Увидел меня. И всё понял."],
    ["Юнги","«Ты знала. С самого начала»."],
    ["Мира","«Да»."],
    ["Юнги","«Ты играла со мной»."],
    ["Мира","«Я хотела сломать тебя. Свести с ума»."],
    ["Юнги","«Почему не сломала?»"],
    ["Мира","«Потому что ты уже сломан. И я не могу добить того, кто на коленях»."],
    ["Нарратор","Он встал. Взял моё лицо в руки."],
    ["Юнги","«Я не прошу прощения. Но я хочу, чтобы ты знала: я не тот, кто убил твою сестру. Я — тот, кто убил человека. А потом стал тем, кого ты видишь»."],
    ["Мира","«И кто ты сейчас?»"],
    ["Юнги","«Тот, кто хочет жить. Впервые за девять лет»."],
    ["Нарратор","Я поцеловала его. Как женщина, которая устала держаться."]
  ],
  c:{q:"Что Мира говорит после поцелуя?",o:[
    ["«Я люблю тебя».","romance",{dm:+20,rom:+25}],
    ["«Я не знаю, что делать».","dialog",{dm:+10,rom:+10}],
    ["«Это ничего не меняет».","investigate",{dm:-10,rom:-10}]
  ]}
},
{
  t:"Глава XV · Ночь", bg:"apartment",
  l:[
    ["Нарратор","Мы не спали. Просто лежали. Я — в его объятиях."],
    ["Юнги","«Расскажи о ней. Какой она была?»"],
    ["Мира","«Упрямой. Смелой. Слишком смелой. Она мечтала изменить мир»."],
    ["Юнги","«Значит, я убил единственного человека, который мог бы меня спасти»."],
    ["Мира","«Нет. Она была бы использована. Она была слишком наивной»."],
    ["Юнги","«А ты?»"],
    ["Мира","«Я — та, кто тебя спасает. Я не наивная»."],
    ["Нарратор","Он поцеловал меня в лоб. Медленно. Как что-то драгоценное."],
    ["Юнги","«Я не заслуживаю тебя»."],
    ["Мира","«Заслуживаешь. Просто не знаешь»."]
  ],
  c:{q:"Что происходит ночью?",o:[
    ["Они остаются вместе.","romance",{dm:+15,rom:+20}],
    ["Он уходит перед рассветом.","dialog",{dm:-5,rom:-5}],
    ["Она спрашивает о его страхах.","investigate",{dm:+10,ss:+5}]
  ]}
},
{
  t:"Глава XVI · Утро", bg:"apartment",
  l:[
    ["Нарратор","Утром он ушёл. Не попрощавшись."],
    ["Мира","«Я не умею прощаться. Я умею только уходить. Прости. Я вернусь. — Ю.»"],
    ["Нарратор","Я прижала записку к груди."],
    ["Мира","«Дурак. Какой же ты дурак»."],
    ["Нарратор","Он вернулся через три дня. С новыми шрамами."],
    ["Юнги","«Хосок. Он слил меня Дэвиду. Я в бегах»."],
    ["Мира","«Значит, будем бежать вместе»."],
    ["Юнги","«Тебя убьют»."],
    ["Мира","«Я девять лет жила, чтобы убить тебя. Умереть рядом — не худший вариант»."],
    ["Нарратор","Он обнял меня. Слишком сильно."],
    ["Юнги","«Я не позволю. Никогда»."],
    ["Мира","«Я не спрашиваю разрешения»."]
  ],
  c:{q:"Что решает Мира?",o:[
    ["Бежать вместе.","romance",{dm:+15,rom:+15}],
    ["Сначала найти могилу Соён.","investigate",{dm:+10,ss:+10}],
    ["Убедить его сдаться.","action",{dm:-15,ty:+5}]
  ]}
},
{
  t:"Глава XVII · Могила", bg:"forest",
  l:[
    ["Нарратор","Мы вернулись в лес. Втроём — я, Юнги и Минхо."],
    ["Нарратор","Копали втроём. Я — первой."],
    ["Нарратор","И нашли. Останки. Обрывки бежевого пальто. Кулон рядом."],
    ["Мира","«Соён...» — я опустилась на колени. Слёз уже не было."],
    ["Юнги","«Мира. Позволь мне»."],
    ["Нарратор","Он взял меня за руку. Поднял."],
    ["Юнги","«Я не отойду. Слышишь? Буду рядом, пока ты не скажешь "хватит"»."],
    ["Мира","«Спасибо»."],
    ["Мира","«Прости меня. За то, что не нашла раньше. За то, что влюбилась в твоего убийцу»."]
  ],
  c:{q:"Что Мира чувствует у могилы?",o:[
    ["Прощение. Наконец-то.","romance",{dm:+15,rom:+15,ss:+10}],
    ["Пустоту.","investigate",{dm:+5,ss:+5}],
    ["Гнев на себя.","action",{dm:-10,rom:-10}]
  ]}
},
{
  t:"Глава XVIII · Подготовка", bg:"forest",
  l:[
    ["Нарратор","Минхо укрыл нас на старой ферме. У него была семья."],
    ["Мира","«Почему ты помогаешь?»"],
    ["Минхо","«Потому что он спас меня однажды. Я был никем»."],
    ["Нарратор","Я смотрела, как Юнги играет с дочерью Минхо. Неумело. Но с такой нежностью."],
    ["Мира","«Ты хороший с детьми»."],
    ["Юнги","«Я не знаю, что с ними делать. Они такие хрупкие»."],
    ["Мира","«Как все мы»."],
    ["Юнги","«Мира. Если это не сработает — что будет?»"],
    ["Мира","«Не знаю. Но мы попробуем»."]
  ],
  c:{q:"Что Мира говорит перед ритуалом?",o:[
    ["«Что бы ни случилось — я с тобой».","romance",{dm:+15,rom:+20}],
    ["«Найдём другой способ».","investigate",{dm:+5,ss:+5}],
    ["«Ради себя, не ради меня».","dialog",{dm:+10,ty:-5}]
  ]}
},
{
  t:"Глава XIX · Друг", bg:"apartment",
  l:[
    ["Нарратор","Минхо сидел напротив. Огромный. С добрым лицом. С двумя пальцами на левой руке — которых не было."],
    ["Минхо","«Я знаю Юнги двенадцать лет. Он спас меня, когда я был никем. Дал работу. Дал имя»."],
    ["Мира","«Почему ты ушёл из клана?»"],
    ["Минхо","«Дочь родилась. Я не хотел, чтобы она росла в этом»."],
    ["Нарратор","Он посмотрел на фото на стене. Маленькая девочка с косичками."],
    ["Минхо","«Знаешь, что самое страшное? Я до сих пор его люблю. Как брата. Даже зная, кто он»."],
    ["Мира","«Я понимаю»."],
    ["Минхо","«Ты — та, кто его спасёт. Я вижу это. По глазам»."],
    ["Нарратор","Он улыбнулся. И в этой улыбке было столько тепла, что я едва не заплакала."],
    ["Минхо","«Не подведи его. Он этого не переживёт»."],
    ["Мира","«Я не подведу»."]
  ],
  c:{q:"Что Мира спрашивает у Минхо?",o:[
    ["«Каким он был раньше?»","romance",{dm:+10,rom:+10}],
    ["«Что мне делать, если он снова убьёт?»","investigate",{dm:+5,ty:+5}],
    ["«Почему ты мне доверяешь?»","dialog",{dm:+10,ss:+5}]
  ]}
},
{
  t:"Глава XX · Ритуал", bg:"forest",
  l:[
    ["Нарратор","Полночь. Часовня. Свечи. Круг соли. Череп Соён на алтаре."],
    ["Мира","«Начинай»."],
    ["Юнги","«Ким Соён. Я убил тебя. Девять лет назад. Я не знал твоего имени. Я похоронил тебя без имени. Я заслуживаю того, чтобы ты меня ненавидела»."],
    ["Нарратор","Свечи дрогнули. Пламя вытянулось. И появилась она."],
    ["Соён","«Я не ненавижу тебя, Мин Юнги»."],
    ["Нарратор","Она стояла между нами. Полупрозрачная. Светящаяся."],
    ["Соён","«Я злилась. Первые годы. Но потом увидела тебя. Ты уже наказан»."],
    ["Юнги","«Прости меня»."],
    ["Соён","«Я прощаю. Давно простила. Ты не позволял себе это услышать»."],
    ["Нарратор","Она повернулась ко мне."],
    ["Соён","«Мира. Ты выросла. И стала сильнее, чем я»."],
    ["Мира","«Я не сильная. Я просто устала ненавидеть»."],
    ["Соён","«Это и есть сила. Ненависть — легко. Прощение — подвиг»."],
    ["Соён","«Будьте счастливы. Оба. Ради меня»."]
  ],
  c:{q:"Что Мира говорит на прощание?",o:[
    ["«Я люблю тебя. Всегда любила».","romance",{dm:+15,rom:+15,ss:+10}],
    ["«Я не забуду тебя. Никогда».","investigate",{dm:+5,ss:+10}],
    ["Молча кивает.","dialog",{dm:+10,ss:+5}]
  ]}
},
{
  t:"Глава XXI · После", bg:"forest",
  l:[
    ["Нарратор","Мы вышли из часовни на рассвете. Рука в руке."],
    ["Юнги","«Тишина. Я ничего не слышу. Впервые за неделю»."],
    ["Мира","«Хорошо?»"],
    ["Юнги","«Да. Но я слышу тебя. И это лучше»."],
    ["Нарратор","Он обнял. Поцеловал — нежно, медленно."],
    ["Мира","«Я люблю тебя»."],
    ["Юнги","«Я не знаю, что это значит. Раньше не знал»."],
    ["Мира","«Теперь узнаешь»."]
  ],
  c:{q:"Что дальше?",o:[
    ["Остаются в часовне до утра.","romance",{dm:+15,rom:+20}],
    ["Минхо звонит.","investigate",{dm:+5,ty:+5}],
    ["Бежать немедленно.","dialog",{dm:+5,ty:-5}]
  ]}
},
{
  t:"Глава XXII · Новость", bg:"apartment",
  l:[
    ["Минхо","«Хосок мёртв. Убит. Дэвид захватил клан»."],
    ["Нарратор","Юнги молчал. Долго."],
    ["Юнги","«Значит, теперь Дэвид ищет меня»."],
    ["Минхо","«Не тебя. Вас обоих. Он знает о Мире»."],
    ["Мира","«Что будем делать?»"],
    ["Юнги","«Бежать. В другой город. Сменить имена»."],
    ["Мира","«Хорошо»."],
    ["Нарратор","В машине он взял меня за руку."],
    ["Юнги","«Я не подведу тебя. Никогда»."],
    ["Мира","«Я знаю»."]
  ]
},
{
  t:"Глава XXIII · Мотель", bg:"apartment",
  l:[
    ["Нарратор","Мотель на трассе. Дешёвый. Две кровати."],
    ["Юнги","«Одна кровать или две?»"],
    ["Мира","«Одна. Мы взрослые люди»."],
    ["Нарратор","Он улыбнулся. Уголком губ. И я поняла, что пропала."],
    ["Нарратор","Ночью он обнимал меня. Крепко."],
    ["Юнги","«Что будет, когда всё закончится?»"],
    ["Мира","«Я хочу, чтобы ты был рядом»."],
    ["Юнги","«А если меня не станет?»"],
    ["Мира","«Тогда я найду тебя. И в следующей жизни. И так — до бесконечности»."],
    ["Нарратор","Он поцеловал меня в плечо. Потом в шею. Потом в губы."]
  ],
  c:{q:"Что происходит утром?",o:[
    ["Остаются в постели весь день.","romance",{dm:+20,rom:+25}],
    ["Он готовит завтрак.","dialog",{dm:+10,rom:+10}],
    ["Обсуждают план мести.","investigate",{dm:+5,ty:+5}]
  ]}
},
{
  t:"Глава XXIV · Признание", bg:"apartment",
  l:[
    ["Нарратор","Утро. Он готовил завтрак. Неумело. Яичница подгорела."],
    ["Мира","«Это ужасно»."],
    ["Юнги","«Я не умею готовить»."],
    ["Мира","«Я тоже»."],
    ["Нарратор","Мы ели и смеялись. Как дети."],
    ["Юнги","«Если бы я мог выбрать одну жизнь. Только эту. Я выбрал бы эту. С тобой»."],
    ["Мира","«Я тоже»."],
    ["Юнги","«Что — тоже?»"],
    ["Мира","«Выбрала бы эту жизнь. С тобой»."],
    ["Нарратор","Он опустился на колени рядом со стулом. Взял моё лицо в руки."],
    ["Юнги","«Я никогда никого не любил. Думал, это слабость»."],
    ["Юнги","«Но ты... ты — причина, по которой я хочу жить»."]
  ],
  c:{q:"Что Мира отвечает?",o:[
    ["«Я люблю тебя».","romance",{dm:+20,rom:+30}],
    ["«А то я поверю».","dialog",{dm:+10,rom:+10}],
    ["Молча целует.","romance",{dm:+15,rom:+20}]
  ]}
},
{
  t:"Глава XXV · Дэвид", bg:"rain",
  l:[
    ["Нарратор","Он нашёл нас через три дня. Через карту, которой я расплатилась."],
    ["Дэвид","«Мин Юнги. И его доктор. Семейная идиллия»."],
    ["Юнги","«Отпусти её. Она ни при чём»."],
    ["Дэвид","«Отпустить? Ты испортил мне план. Я не отпущу никого»."],
    ["Нарратор","Перестрелка. Дым. Крики."],
    ["Нарратор","Юнги закрыл меня собой. Я почувствовала, как его тело содрогнулось."],
    ["Мира","«Юнги! Нет! Не смей!»"],
    ["Нарратор","Мы уехали. Я вела машину одной рукой, другой пыталась остановить кровь."],
    ["Юнги","«Не плачь. Слышишь?»"],
    ["Мира","«Дурак. Ты не должен был»."],
    ["Юнги","«Должен был. Всегда должен»."]
  ],
  c:{q:"Куда Мира везёт его?",o:[
    ["В больницу.","investigate",{dm:+5,ty:-5}],
    ["К Минхо.","dialog",{dm:+10,rom:+5}],
    ["В безлюдное место.","romance",{dm:+15,rom:+10}]
  ]}
},
{
  t:"Глава XXVI · Больница", bg:"rain",
  l:[
    ["Нарратор","Он выжил. Врачи сказали — чудо. Я сказала — упрямство."],
    ["Нарратор","Я сидела рядом. Три дня. Держала его руку."],
    ["Мира","«Я здесь. Я всегда буду здесь»."],
    ["Нарратор","На четвёртый день он открыл глаза."],
    ["Юнги","«Ты выглядишь ужасно»."],
    ["Мира","«Ты тоже»."],
    ["Юнги","«Я люблю тебя»."],
    ["Нарратор","Впервые. Вслух. Без боли."],
    ["Мира","«Я знаю. Я тоже»."]
  ],
  c:{q:"Что Мира решает?",o:[
    ["Остаться с ним.","romance",{dm:+15,rom:+15}],
    ["Уйти. Пока Дэвид не найдёт.","investigate",{dm:-10,rom:-10}],
    ["Написать письмо и уйти.","dialog",{dm:+5,rom:+5}]
  ]}
},
{
  t:"Глава XXVII · Письмо", bg:"rain",
  l:[
    ["Нарратор","Ночью он спал. Я написала письмо. Слёзы капали на бумагу."],
    ["Мира","«Юнги. Я не умею прощаться. Наверное, потому что не хочу. Но я должна»."],
    ["Мира","«Ты должен жить. Ради себя. Ты заслужил. Ты прощён. И я прощаю тебя. Окончательно»."],
    ["Мира","«Если бы я могла выбрать — я выбрала бы тебя. Снова. И снова»."],
    ["Мира","«Будь счастлив. Ради меня. — Твоя Мира»."],
    ["Нарратор","Я положила письмо на тумбочку. Рядом — кулон Соён. И ушла."],
    ["Нарратор","Не потому что не любила. Потому что любила слишком сильно."],
    ["Нарратор","Я ушла. В ночь. В дождь. В никуда."]
  ]
},
{
  t:"Глава XXVIII · Пустота", bg:"rain",
  l:[
    ["Нарратор","Он проснулся — а меня нет. Прочитал письмо. И плакал. Впервые. По-настоящему."],
    ["Нарратор","Минхо рассказал: Юнги не спал неделю. Искал меня."],
    ["Нарратор","А я была далеко. В маленьком городе. С новой фамилией."],
    ["Нарратор","Я открыла клинику. Лечила людей."],
    ["Нарратор","Но каждую ночь я видела его во сне."],
    ["Нарратор","И каждое утро просыпалась с мыслью: «А что, если бы я осталась?»"],
    ["Нарратор","Я знала только одно: я всё ещё люблю. И буду любить. До конца."]
  ]
},
{
  t:"Глава XXIX · Год", bg:"rain",
  l:[
    ["Нарратор","Год прошёл. Дэвид арестован. Клан разрушен. Компромат Юнги сработал."],
    ["Нарратор","Он был свободен. И я — тоже."],
    ["Нарратор","Я стояла у окна клиники. Думала: где он? Помнит ли?"],
    ["Нарратор","Дверь открылась. Я обернулась."],
    ["Нарратор","Он стоял на пороге. Похудевший. С новыми морщинами. С тем же шрамом."],
    ["Юнги","«Мне сказали, вы помогаете тем, кто потерял себя»."],
    ["Мира","«Мин Юнги»."],
    ["Юнги","«Доктор Ким. Я искал вас»."],
    ["Мира","«Год»."],
    ["Юнги","«Год. По всем городам. По всем клиникам»."],
    ["Мира","«Зачем?»"],
    ["Юнги","«Потому что ты — причина, по которой я жив. И я не собираюсь терять тебя снова»."],
    ["Нарратор","Он взял меня за руку. Поднёс к губам. Поцеловал ладонь."],
    ["Юнги","«Я люблю тебя, Мира. Всегда любил»."]
  ],
  c:{q:"Что Мира отвечает?",o:[
    ["«Я тоже. Всегда».","romance",{dm:+25,rom:+30}],
    ["«Ты опоздал на год».","dialog",{dm:+10,rom:+10}],
    ["«Я не знаю, смогу ли снова».","investigate",{dm:+5,rom:+5}]
  ]}
},
{
  t:"Глава XXX · Дом", bg:"apartment",
  l:[
    ["Нарратор","Он остался. В моём городе. В моей жизни. В моём сердце."],
    ["Нарратор","Через месяц мы сняли маленькую квартиру. С окнами на парк. С двумя чашками кофе по утрам."],
    ["Нарратор","Он нашёл работу. Охрана. Легально. Скучно. Идеально."],
    ["Мира","«Ты будешь сидеть тут весь день?»"],
    ["Юнги","«Да. Пока ты не закончишь»."],
    ["Мира","«Почему?»"],
    ["Юнги","«Потому что я хочу смотреть на тебя. Всё время. Каждую секунду»."],
    ["Нарратор","Я смеялась. И плакала. Одновременно."],
    ["Нарратор","Ночью мы лежали в обнимку. Смотрели в потолок. Молчали."],
    ["Нарратор","И это было счастье. Простое. Тихое. Настоящее."]
  ]
},
{
  t:"Глава XXXI · Собака, которая не лает", bg:"train",
  l:[
    ["Нарратор","Через год мы вернулись в тот лес. Где нашли её могилу."],
    ["Нарратор","Поставили памятник. Простой. С эпитафией: «Любившая слишком сильно»."],
    ["Мира","«Она бы гордилась нами»."],
    ["Юнги","«Думаешь?»"],
    ["Мира","«Знаю»."],
    ["Нарратор","Вечером сидели на крыльце нашего дома."],
    ["Юнги","«Ты знаешь, почему я — собака, которая не лает?»"],
    ["Мира","«Почему?»"],
    ["Юнги","«Потому что я не умел говорить. Не умел чувствовать. А ты научила. Ты — единственная, кто услышал мой лай. Даже когда я молчал»."],
    ["Нарратор","Я прижалась к нему."],
    ["Мира","«Я люблю тебя, Мин Юнги»."],
    ["Юнги","«А я — тебя, Ким Мира. И буду любить. Всегда»."],
    ["Нарратор","Солнце село. А мы сидели — и не боялись. Мы прошли через темноту. Вместе."],
    ["Нарратор","Конец. Спасибо, что прошли этот путь с нами."]
  ],
  final:true
}
];

/* ============================================================
   ДВИЖОК
   ============================================================ */
function $(id){return document.getElementById(id);}

function showScreen(id){
  var screens = document.querySelectorAll('.screen');
  for(var i=0;i<screens.length;i++) screens[i].classList.remove('active');
  var target = $(id);
  if(target) target.classList.add('active');
  setRain(id === 'scr-game' || id === 'scr-title');
  if(id !== 'scr-game') clearCharacter();
}

function setRain(active){
  var r = $('rain');
  if(!active){ r.classList.remove('active'); return; }
  r.innerHTML = '';
  for(var i=0;i<50;i++){
    var d = document.createElement('div');
    d.className = 'drop';
    d.style.left = Math.random()*100 + '%';
    d.style.animationDuration = (0.6 + Math.random()*0.6) + 's';
    d.style.animationDelay = (Math.random()*2) + 's';
    d.style.opacity = 0.3 + Math.random()*0.5;
    r.appendChild(d);
  }
  r.classList.add('active');
}

function newGame(){
  state.ch = 0;
  state.line = 0;
  state.params = { dm:20, dy:15, rom:0, ss:10, ty:60 };
  clearCharacter();
  showScreen('scr-game');
  setTimeout(loadChapter, 200);
}

function continueGame(){
  try {
    var saved = localStorage.getItem('dogVN_save');
    if(saved){
      var data = JSON.parse(saved);
      state.ch = data.ch || 0;
      state.line = data.line || 0;
      state.params = data.params || { dm:20, dy:15, rom:0, ss:10, ty:60 };
      clearCharacter();
      showScreen('scr-game');
      setTimeout(loadChapter, 200);
      showToast('Игра загружена');
    } else {
      showToast('Сохранений нет');
    }
  } catch(e) {
    showToast('Ошибка загрузки');
  }
}

function exitToMenu(){
  saveGame();
  showScreen('scr-menu');
}

function loadChapter(){
  var ch = chapters[state.ch];
  if(!ch){ showToast('Конец'); showScreen('scr-menu'); return; }
  $('ch-label').textContent = ch.t;
  setRain(ch.bg === 'rain' || ch.bg === 'forest');
  state.line = 0;
  $('choices').innerHTML = '';
  clearCharacter();
  renderLine();
}

function renderLine(){
  var ch = chapters[state.ch];
  if(!ch) return;
  var line = ch.l[state.line];
  if(!line) return;

  var speaker = line[0] || '';
  var text = line[1] || '';

  $('speaker').textContent = speaker;
  var dt = $('dialogue-text');
  dt.className = 'dialogue-text' + (speaker === 'Нарратор' ? ' narr' : '');
  dt.textContent = '';

  var isRomance = /Признание|Ритуал|Мотель|Ночь|После|Дом|Друг/.test(ch.t);
  var isTense = ch.bg === 'rain' || /Дэвид|Засада|Погоня|Визит/.test(ch.t);

  if(speaker === 'Соён'){
    renderCharacter('soyeon', { emotion: isTense ? 'emotional' : 'soft', ghost: true });
  } else if(speaker === 'Хосок'){
    renderCharacter('hoseok', { emotion: isTense ? 'tense' : 'portrait', tense: true });
  } else if(speaker === 'Дэвид'){
    renderCharacter('david', { emotion: isTense ? 'tense' : 'smile', tense: true });
  } else if(speaker === 'Минхо'){
    renderCharacter('minho', { emotion: isRomance ? 'smile' : 'calm' });
  } else if(speaker === 'Суджин'){
    renderCharacter('sujin', { emotion: isRomance ? 'warm' : 'calm' });
  } else if(speaker === 'Хана'){
    renderCharacter('hana', { emotion: 'smile' });
  } else if(speaker === 'Пак'){
    renderCharacter('pak', { emotion: isTense ? 'tense' : 'portrait' });
  } else if(speaker === 'Доктор Чон' || speaker === 'Чон'){
    renderCharacter('chon', { emotion: 'warm' });
  } else if(speaker === 'Чой Джун' || speaker === 'Джун'){
    renderCharacter('jun', { emotion: isTense ? 'tense' : 'portrait', tense: true });
  } else if(speaker === 'Дживон'){
    renderCharacter('jiwon', { emotion: 'nervous' });
  } else if(speaker === 'Сери'){
    renderCharacter('seri', { emotion: isTense ? 'calm' : 'sharp', tense: true });
  } else if(speaker === 'Юнги'){
    renderCharacter('yungi', {
      emotion: isTense ? 'tense' : (isRomance ? 'emotional' : 'calm'),
      romance: isRomance, tense: isTense
    });
  } else if(speaker === 'Мира' || speaker === 'Нарратор'){
    renderCharacter('mira', {
      emotion: isRomance ? 'emotional' : (speaker === 'Мира' ? 'portrait' : 'calm'),
      romance: isRomance, tense: isTense
    });
  } else {
    renderCharacter('mira', { emotion: 'portrait', tense: isTense });
  }

  currentText = text;
  typing = true;
  var i = 0;
  clearInterval(typeTimer);
  typeTimer = setInterval(function(){
    if(i < text.length){
      dt.textContent += text[i];
      i++;
    } else {
      clearInterval(typeTimer);
      typing = false;
      checkEnd();
    }
  }, 16);

  $('hint').style.display = 'block';
  $('choices').innerHTML = '';
}

function checkEnd(){
  var ch = chapters[state.ch];
  if(state.line >= ch.l.length - 1){
    $('hint').style.display = 'none';
    if(ch.c){
      showChoice(ch.c);
    } else {
      showNextButton();
    }
  }
}

function showChoice(choice){
  var container = $('choices');
  container.innerHTML = '';
  var q = document.createElement('div');
  q.style.cssText = 'color:var(--gold);font-size:12px;letter-spacing:3px;text-transform:uppercase;margin-bottom:8px;padding:0 4px';
  q.textContent = choice.q;
  container.appendChild(q);

  choice.o.forEach(function(opt){
    var btn = document.createElement('button');
    btn.className = 'choice ' + (opt[1] || 'dialog');
    btn.textContent = opt[0];
    btn.onclick = function(){
      var eff = opt[2] || {};
      for(var k in eff){
        if(state.params[k] !== undefined){
          state.params[k] = Math.max(0, Math.min(100, state.params[k] + eff[k]));
        }
      }
      container.innerHTML = '';
      showNextButton();
    };
    container.appendChild(btn);
  });
}

function showNextButton(){
  var container = $('choices');
  container.innerHTML = '';
  var btn = document.createElement('button');
  btn.className = 'btn btn-primary btn-lg';
  btn.style.margin = '10px auto 0';
  btn.style.display = 'block';

  if(state.ch < chapters.length - 1){
    btn.textContent = 'Глава ' + (state.ch + 2) + ' →';
    btn.onclick = function(){
      state.ch++;
      loadChapter();
    };
  } else {
    btn.textContent = 'В главное меню';
    btn.onclick = function(){ showScreen('scr-menu'); };
  }
  container.appendChild(btn);
}

function advance(){
  var ch = chapters[state.ch];
  if(!ch) return;
  if(typing){
    clearInterval(typeTimer);
    $('dialogue-text').textContent = currentText;
    typing = false;
    checkEnd();
    return;
  }
  if(state.line < ch.l.length - 1){
    state.line++;
    renderLine();
  }
}

function saveGame(){
  try {
    localStorage.setItem('dogVN_save', JSON.stringify(state));
    showToast('Сохранено');
  } catch(e) {
    showToast('Ошибка сохранения');
  }
}

function showStats(){
  var p = state.params;
  showToast('♡ Мира→Юнги: ' + p.dm + ' · Юнги→Мира: ' + p.dy + ' · Романтика: ' + p.rom + ' · Связь: ' + p.ss + ' · Тьма: ' + p.ty);
}

var modalCallback = null;
function confirmAction(title, text, cb){
  $('modal-title').textContent = title;
  $('modal-text').textContent = text;
  $('modal').classList.add('active');
  modalCallback = cb;
}
function confirmModal(){
  $('modal').classList.remove('active');
  if(modalCallback){ modalCallback(); modalCallback = null; }
}
function closeModal(){
  $('modal').classList.remove('active');
  modalCallback = null;
}

var toastTimer = null;
function showToast(text){
  var t = $('toast');
  t.textContent = text;
  t.classList.add('active');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(function(){ t.classList.remove('active'); }, 2200);
}

$('scr-game').addEventListener('click', function(e){
  if(e.target.closest('.btn')) return;
  if(e.target.closest('.icon-btn')) return;
  if(e.target.closest('.choice')) return;
  if(e.target.closest('.char-photo')) return;
  if(e.target.closest('.char-svg')) return;
  advance();
});

document.addEventListener('keydown', function(e){
  if(e.key === 'Space' || e.key === 'Enter'){
    if($('scr-game').classList.contains('active')){
      e.preventDefault();
      advance();
    }
  }
  if(e.key === 'Escape'){
    if($('modal').classList.contains('active')) closeModal();
  }
});

setRain(true);
</script>
</body>
</html>

