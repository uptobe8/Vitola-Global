(()=>{'use strict';
const overlay=document.getElementById('jiv-intro-overlay');
if(!overlay)return;
const motion=matchMedia('(prefers-reduced-motion: reduce)');
const backup=overlay.querySelector('button'),frame=document.createElement('iframe');
frame.title='Bienvenida cinematográfica Vitola Global';frame.setAttribute('allow','autoplay');
const blocked=[document.getElementById('jiv-view'),document.getElementById('jiv-navigation')].filter(Boolean);
const previous=blocked.map(el=>el.inert);let done=false,source,watchdog;
function dismiss(){if(done)return;done=true;clearTimeout(watchdog);window.removeEventListener('message',receive);window.removeEventListener('keydown',escape);if(motion.removeEventListener)motion.removeEventListener('change',reduce);if(source)source.remove();delete window.JiVitolaIntroSource;overlay.classList.add('jiv-intro-leaving');
const release=()=>{overlay.remove();document.documentElement.classList.remove('jiv-intro-active');blocked.forEach((el,i)=>{el.inert=previous[i]});};
if(motion.matches)release();else setTimeout(release,350);
}
function receive(e){if(e.source===frame.contentWindow&&(e.origin===location.origin||e.origin==='null')&&e.data?.type==='jivitola:intro-complete'&&e.data.variant==='sphere')dismiss()}
function escape(e){if(e.key==='Escape')dismiss()}
function reduce(e){if(e.matches)dismiss()}
backup.addEventListener('click',dismiss);window.addEventListener('message',receive);window.addEventListener('keydown',escape);if(motion.addEventListener)motion.addEventListener('change',reduce);
blocked.forEach(el=>{el.inert=true});document.documentElement.classList.add('jiv-intro-active');overlay.hidden=false;backup.focus({preventScroll:true});watchdog=setTimeout(dismiss,11000);
if(motion.matches){
  const logo=document.createElement('img');
  logo.className='jiv-intro-static';
  logo.src='assets/8195a5b4f1855980.webp';
  logo.alt='Vitola Global';
  overlay.prepend(logo);
  clearTimeout(watchdog);
  watchdog=setTimeout(dismiss,6000);
  return;
}
source=document.createElement('script');source.src='js/intro-content.js?v=19-intro3';source.async=true;source.onerror=dismiss;source.onload=()=>{if(done){delete window.JiVitolaIntroSource;return}const content=window.JiVitolaIntroSource;delete window.JiVitolaIntroSource;if(typeof content!=='string'){dismiss();return}frame.addEventListener('load',()=>{if(done)return;try{const skip=frame.contentDocument?.getElementById('skip');if(skip&&frame.contentWindow.JiVitolaIntro){backup.hidden=true;skip.focus({preventScroll:true});}}catch{}});frame.srcdoc=content;overlay.prepend(frame)};document.head.append(source);
})();
