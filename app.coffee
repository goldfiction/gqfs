fs=require 'fs'
gqfs={}
@gqfs=gqfs

gqfs.mkdir=(folder)->
  fs.mkdirSync(folder,{recursive:true})
  return null

gqfs.rmdir=(folder)->
  fs.rmdirSync(folder,{recursive: true})
  return null

gqfs.readFile=(file)->
  return fs.readFileSync(file).toString()

gqfs.writeFile=(file,str)->
  return fs.writeFileSync(file,str)

gqfs.copy=(from,to)->
  fs.copyFileSync(from,to)
  return null

gqfs.stat=(file)->
  return fs.statSync(file)

gqfs.filesize=(file)->
  return gqfs.stat(file).size

gqfs.dir=(folder)->
  return fs.readdirSync(folder)

gqfs.exists=(file)->
  return fs.existsSync(file)

gqfs.prettyJSON=(json)->
  return JSON.stringify(json,null,2)

