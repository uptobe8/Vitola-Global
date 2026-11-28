(()=>{'use strict';
const read=id=>JSON.parse(document.getElementById(id).textContent),routes=read('jiv-routes'),assets=read('jiv-assets'),content=read('jiv-content'),areas=read('jiv-areas'),host=document.getElementById('jiv-view'),nav=document.getElementById('jiv-navigation');
let current='',currentArea='';const has=id=>Object.prototype.hasOwnProperty.call(routes,id);
const make=(id,label)=>{const a=document.createElement('a');a.href='#'+id;a.textContent=label;return a};
const departments=document.getElementById('jiv-departments');departments.append(make('inicio','Inicio · todos los departamentos'));for(const [id,label] of Object.entries(areas))departments.append(make(id,label));
function closeMenus(){for(const d of document.querySelectorAll('#jiv-navigation details[open],.mobile-menu[open],.p-nav[open]'))d.open=false;}
function render(){let hash=location.hash.slice(1);try{hash=decodeURIComponent(hash)}catch(e){}let id=hash==='departamentos'?'inicio':hash||'inicio';if(!has(id)){id='inicio';history.replaceState(null,'','#inicio');}const [area,title]=routes[id];
if(current!==id){host.innerHTML=content[id];const p=host.firstElementChild;p.classList.add('jiv-active');for(const e of p.querySelectorAll('[data-jiv-img]'))e.src=assets[e.dataset.jivImg];current=id;}
const l=document.getElementById('jiv-area');l.href='#'+area;document.getElementById('jiv-area-label').textContent=area==='inicio'?'Mi área':'Mi área';l.title=areas[area]||'Inicio';
const views=document.getElementById('jiv-views');if(currentArea!==area){views.replaceChildren();const h=document.createElement('strong');h.textContent=areas[area]||'Departamentos';views.append(h);if(area==='inicio'){for(const [k,v] of Object.entries(areas))views.append(make(k,v));}else{views.append(make(area,'Home del departamento'));for(const [k,v] of Object.entries(routes))if(v[0]===area&&k!==area)views.append(make(k,v[1]));}currentArea=area;}
for(const a of nav.querySelectorAll('a[href]')){const active=a.getAttribute('href')==='#'+id;a.toggleAttribute('aria-current',active);if(active)a.setAttribute('aria-current','page');}
closeMenus();document.title='JiVitola Suite V17 · '+title;window.scrollTo(0,0);if(hash==='departamentos'){requestAnimationFrame(()=>document.getElementById('departamentos')?.scrollIntoView({block:'start'}));}
}
window.addEventListener('hashchange',render);window.addEventListener('pageshow',()=>{if(!host.firstElementChild)render()});
document.addEventListener('click',e=>{const a=e.target.closest('a[href^="#"]');if(a){closeMenus();if(a.getAttribute('href')===location.hash){if(a.getAttribute('href')==='#departamentos')document.getElementById('departamentos')?.scrollIntoView();else window.scrollTo(0,0);}}else if(!e.target.closest('#jiv-navigation')){for(const d of nav.querySelectorAll('details[open]'))d.open=false;}});
nav.addEventListener('toggle',e=>{if(e.target.tagName==='DETAILS'&&e.target.open)for(const d of nav.querySelectorAll('details[open]'))if(d!==e.target)d.open=false;},true);
document.addEventListener('keydown',e=>{if(e.key==='Escape')closeMenus()});render();
})();
