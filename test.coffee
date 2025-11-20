app=require './app.coffee'
assert=require 'assert'
tests=require 'gqtest'

it=tests.it
run=tests.doRun

gqfs=app.gqfs

o=
  testdir:"/tmp/test/folderabc"
  testfile:"/tmp/test/folderabc/fileabc"
  testfile2:"/tmp/test/folderabc/fileabc2"
  text:"abc"
  size:3

# dummy test for code integrity
it "should be able to run",(done)->
  done()

it "should be able to make dir",(done)->
  gqfs.mkdir(o.testdir)
  assert.equal gqfs.exists(o.testdir),true
  done()

it "should be able to remove dir",(done)->
  gqfs.rmdir(o.testdir)
  assert.notEqual gqfs.exists(o.testdir),true
  done()

it "should be able to write then read file",(done)->
  gqfs.mkdir(o.testdir)
  gqfs.writeFile(o.testfile,o.text)
  text=gqfs.readFile(o.testfile)
  assert.equal text,o.text
  done()

it "should be able to copy file and get file size",(done)->
  gqfs.copy o.testfile,o.testfile2
  text=gqfs.readFile(o.testfile2)
  size=gqfs.filesize(o.testfile2)
  assert.equal text,o.text
  assert.equal size,o.size
  done()

it "should be able to pretty json",(done)->
  o2={abc:123,d:{e:5}}
  str2=gqfs.prettyJSON(o2)
  str3='{\n  "abc": 123,\n  "d": {\n    "e": 5\n  }\n}'
  #console.log str2
  assert.equal str2,str3
  done()

it "should be able to dir a folder",(done)->
  dir=gqfs.dir(o.testdir)
  dir2=[ 'fileabc', 'fileabc2' ]
  #console.log dir
  assert.equal gqfs.prettyJSON(dir),gqfs.prettyJSON(dir2)
  done()

run()