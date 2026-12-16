// Exercise the assembled Pages entry without requiring a GPU.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {join} from 'node:path'
import {runInNewContext} from 'node:vm'

const dir=process.argv[2]||'dist'
const read=file=>readFileSync(join(dir,file),'utf8')
const html=read('index.html')
const redirect=html.match(/<script>([\s\S]*?)<\/script>/)[1]
const original=readFileSync(new URL('../web/orbit/index.html',import.meta.url),'utf8')
assert.equal(html.replace('<script>'+redirect+'</script>\n',''),original)
for(const hash of ['','#orbit=v2.123','#v1:123','#v2:abc']){
    const changes=[]
    runInNewContext(redirect,{location:{hash,search:'?keep=1',replace:url=>changes.push(url)}})
    assert.deepEqual(changes,hash.startsWith('#v')?['classic.html?keep=1'+hash]:[])
}
const shaders=html.match(/[\w-]+-[a-f0-9]{16}\.wgsl/g)
assert.equal(shaders.length,2)
for(const file of shaders)assert.match(read(file),/@compute/)
const manifest=read('classic.html').match(/manifest="([^"]+)"/)[1]
assert.ok(JSON.parse(read(manifest)))
for(const file of ['colors/index.html','viewer/index.html','profile.html'])assert.ok(read(file))
console.log('Orbit, both shaders, saved links and classic assets passed')
