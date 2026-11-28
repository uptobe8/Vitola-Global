from pathlib import Path
from playwright.sync_api import sync_playwright
import json,sqlite3
from lxml import html
r=Path(__file__).resolve().parents[1];s=(r/'JiVitola_Suite_V17.html').read_text();d=html.fromstring(s,parser=html.HTMLParser(huge_tree=True));content=json.loads(d.xpath('//script[@id="jiv-content"]/text()')[0]);areas=json.loads(d.xpath('//script[@id="jiv-areas"]/text()')[0]);mods={}
for a in areas:
 e=html.fromstring(content[a]);mods[a]=e.xpath('.//a[contains(concat(" ",normalize-space(@class)," ")," module ") or contains(concat(" ",normalize-space(@class)," ")," it-homecard ") or contains(concat(" ",normalize-space(@class)," ")," sec-homecard ")]/@href')
print({k:len(v) for k,v in mods.items()},sum(map(len,mods.values())),flush=True);assert sum(map(len,mods.values()))==79
with sync_playwright() as p:
 b=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox']);pg=b.new_page(viewport={'width':390,'height':844},has_touch=True,is_mobile=True);pg.set_content(s,wait_until='domcontentloaded',timeout=90000)
 results=pg.evaluate('''async mods=>{const click=async(a)=>{if(!a)throw Error('no anchor');const dest=a.getAttribute('href');if(location.hash===dest){a.click();return;}const p=new Promise(r=>addEventListener('hashchange',r,{once:true}));a.click();await p;};let n=0;for(const [area,links] of Object.entries(mods)){await click(document.querySelector('#jiv-departments a[href="#'+area+'"]'));for(const route of links){const page=document.querySelector('#jiv-view>.page');const anchor=page.querySelector('a[href="'+route+'"].module,a[href="'+route+'"].it-homecard,a[href="'+route+'"].sec-homecard');await click(anchor);if(document.querySelector('#jiv-view>.page').id!==route.slice(1))throw Error(route);await click(document.getElementById('jiv-area'));if(document.querySelector('#jiv-view>.page').id!==area)throw Error(area);n++;}}return n}''',mods);assert results==79;print('OK 79/79 enlaces de módulos desde sus Homes y retorno al área en móvil',flush=True)
 # Actual global menu click and reset when opening a deep link in the same document.
 pg.locator('#jiv-dept-menu summary').click();pg.locator('#jiv-departments a[href="#seguridad"]').click();pg.locator('#jiv-view>#seguridad').wait_for();pg.locator('#jiv-view-menu summary').click();pg.locator('#jiv-views a[href="#sec-45"]').click();pg.locator('#jiv-view>#sec-45').wait_for();assert pg.locator('#jiv-navigation').is_visible();print('OK acceso al último módulo y última vista desde menú global',flush=True);b.close()
