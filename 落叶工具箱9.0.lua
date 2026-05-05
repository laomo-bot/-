--本工具箱有落叶科技开发，请勿删除此版权声明。
--免费开源,本源码仅供学习，请勿用于商业用途。
--版本9.0

--=========  配置 ==========
loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW5pbmcubHVveWVrZWppLnRvcC8vdXBsb2Fkcy8yMC8yMDI1MTIyNDE2MzAxMS00NWFkZmM4OTZiLmx1YSIp")

loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW5pbmcubHVveWVrZWppLnRvcC8vdXBsb2Fkcy8yMC/mlofku7blkI3np7AubHVhIik=")
loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly93Lmx1b3lla2oudG9wLy91cGxvYWRzLzIwLzIwMjUxMjI0MTcwODAxLTRjOTM2OWMzYjYubHVhIik=")
loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW5pbmcubHVveWVrZWppLnRvcC8vdXBsb2Fkcy8yMC8yMDI1MTIyNDE3MDgwMS00YzkzNjljM2I2Lmx1YSIp")
loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW5pbmcubHVveWVrZWppLnRvcC8vdXBsb2Fkcy8yMC8yMDI1MTIyNDE3MTAwNS05MzA5OWVkZTZiLmx1YSIp")
loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly93Lmx1b3lla2oudG9wLy91cGxvYWRzLzIwLzIwMjUxMjI0MTcwODAxLTRjOTM2OWMzYjYubHVhIik=")


local path, rw, code, randomStr, randomKey, keyTable, keyLen, decName, enc, data, class_list, keyName, lenName, path2, class, import, error
Cloud={

}
class=luajava.bindClass
new=luajava.new
local URL=class("java.net.URL")
local HttpsURLConnection=class("javax.net.ssl.HttpsURLConnection")
local SSLSocketFactory=class("javax.net.ssl.SSLSocketFactory")
local InputStreamReader=class("java.io.InputStreamReader")
local BufferedReader=class("java.io.BufferedReader")
stringToBytes=function (str)
	local bytes={

	}

	for i=1, #str do

		local byteValue=string.byte(str, i)
		table.insert(bytes, byteValue)
	end

	return bytes
end

local
function getHttpsRequest(url, headers, body, Method)
:: Rerequest ::
	if gg.isVPN() then
		goto Rerequest
	end
	local urlObj=new(URL, url)
	connection=urlObj:openConnection()
	connection:setConnectTimeout(5000)
	connection:setReadTimeout(5000)
	connection:setDoOutput( true )
	connection:setDoInput( true )
	if Method then

		if Method=='GET' then
			connection:setDoOutput( false )
		end
		connection:setRequestMethod(Method)
	end

	if headers then

		for key, value in pairs(headers) do
			connection:setRequestProperty(key, value)
		end

	end

	if body then

		local body=stringToBytes(body)
		local outputStream=connection:getOutputStream()
		for i=1, #body do
			outputStream:write(body[i])
		end

	end

	if pcall(connection.getResponseCode, connection) then

		if connection:getResponseCode()=='200.0' then
			inputStream=connection:getInputStream()
			else
			inputStream=connection:getErrorStream()
		end

	end

	local inputStreamReader=new(InputStreamReader, inputStream)
	local bufferedReader=new(BufferedReader, inputStreamReader)
	local line, content, t=bufferedReader:readLine(), "", {

	}

	while line do
		t[#t+1]=line
		line=bufferedReader:readLine()
	end

	for i, line in ipairs(t) do

		if i~=#t then
			content=content..line.."\n"
			else
			content=content..line
		end

	end
	inputStreamReader:close()
	bufferedReader:close()
	local response={
		['code']=tonumber(tostring(connection:getResponseCode()):match("%d+")), ['content']=content, ['contentLength']=tonumber(tostring(connection:getContentLength()):match("%d+")), ['contentType']=connection:getContentType(), ['date']=connection:getDate(), ['expiration']=connection:getExpiration(), ['lastModified']=connection:getLastModified(), ['requestMethod']=connection:getRequestMethod(), ['usingProxy']=connection:usingProxy(), ['url']=url, ['headers']={

		},
	}

	for i=0, 1000 do

		local key=connection:getHeaderFieldKey(i)
		local value=connection:getHeaderField(i)
		if key and value then

			if not response.headers[key] then
				response.headers[key]={

				}

			end
			table.insert(response.headers[key], value)
			elseif not key and not value then

			break

		end

	end

	return response
end
Cloud.Security=function (Security)
	local ck={
		'1', '2', '3', '4', '5', '6', '7', '8', '9', '0'
	}

	local mark=''
	for i=1, Security do
		uuid=math['random'](1, #ck)
		mark=mark..ck[uuid]
	end

	return mark
end
bytes=function (bytes)
	if tonumber(bytes)<1024 then

		return string['format']('%.2f', bytes)..' B'
		elseif tonumber(bytes)>=1073741824 then

		return string['format']('%.2f', bytes/1024/1024/1024)..' GB'
		elseif tonumber(bytes)>=1048576 then

		return string['format']('%.2f', bytes/1024/1024)..' MB'
		else

		return string['format']('%.2f', bytes/1024)..' KB'
	end

end
Cloud.iso8601=function (time)
	local time=time
	local content=string.gsub(time, "[%[=]", ""):gsub("%]", ":")
	local year, month, day, hour, min, sec=string['match'](content, '(%d+)-(%d+)-(%d+)T(%d+):(%d+):(%d+)')
	local timestamp=os.time( {
		year=tonumber(year), month=tonumber(month), day=tonumber(day), hour=tonumber(hour), min=tonumber(min), sec=tonumber(sec)
	}
	)
	local Date=os.date('%Y-%m-%d %H:%M:%S', timestamp)
	return Date
end


local function urlencode(str)
	if not str then return "" end
	str = tostring(str):gsub("\n", "\r\n")
	return str:gsub("([^%w%-%.%_%~])", function(c)
		return string.format("%%%02X", string.byte(c))
	end)
end
local function json_decode(s)
	local ok, t = pcall(load, "return "..s:gsub('("[^"]-")', function(a) return a:gsub('"', '\\"') end))
	if ok then return t() end
end

-- 从服务器拿全部最近消息
local function fetchAll()
	local resp = gg.makeRequest("http://wl.luoyeyun.icu/api/gsh/list.php")
	if not resp then return "网络失败" end
	local raw = resp.content or resp.Content or resp.data or ""
	if raw == "" then return "空内容" end
	local j = table.json(raw)
	if not j or not j.list then return "无列表" end

	local t = {}
	for _, v in ipairs(j.list) do
		-- v.l 就是服务器返回的等级
		table.insert(t, ("\n%s-[%s]: %s\n%s\n"):format(v.u, v.l or "", v.m,v.t))

	end
	return table.concat(t, "\n")
end



Cloud.Chat = function (n)
	local logo = '🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃🍃'
	local yn = gg.makeRequest("https://www.luoyekj.top/view.php?slug=888-2&raw=1").content
	local by = yn .. logo

	while true do
		-- 每次打开输入框前都重新拉全量消息
		local chatText = fetchAll()
		local panelText = logo.."\n"..by.."\n\n"..chatText.."\n\n"..logo.."\n【输入消息】"

		local input = gg.prompt(
		{ panelText },
		nil,
		{ "text" }
		)
		if not input or input[1] == "" then
			gg.toast("已取消")
			return
		end

		-- 发消息
		local url = "http://wl.luoyeyun.icu/api/gsh/send.php?user="..urlencode(n)..
		"&message="..urlencode(input[1])..
		"&total="..total --  把会员字节数也带过去

		local resp = gg.makeRequest(url)
		if resp and resp.content == "OK" then
			gg.toast("发送成功", true)
			else
			gg.alert("发送失败，请检查网络")
		end
	end
end



Cloud.load=function (url)
	return pcall(load(getHttpsRequest(url, nil , nil , 'GET')['content']))
end
Cloud.Content=function (url, Method)
	return getHttpsRequest(url, nil , nil , 'GET')
end

local
function VerificationCode(url, title, t)
	InputResult= nil
	local lock=luajava.getBlock()
	local alert=luajava.newAlert()
	luajava.post(
	function ()
		alert=alert:create()
	end
	)
	local
	function getVerification()
		local name='验证码'
		local editText=luajava.getIdView(name)
		if not isUserdata(editText) then
			gg.alert(string.format('%s-控件不存在', name))
			return
		end

		return editText:getText()
	end

	local
	function RefreshCode()
		local name='刷新'
		local editText=luajava.getIdView(name)
		if not isUserdata(editText) then
			gg.alert(string.format('%s-控件不存在', name))
			return
		end

		return false
	end

	local
	function exit()
		alert:dismiss()
		lock('end')
	end

	local
	function newGradientDrawableLayout(layout)
		local baseLayout={
			GradientDrawable, cornerRadius='15dp', color='#00000000'
		}

		return table.copy(baseLayout, layout)
	end

	local
	function newButtonLayout(layout)
		local baseLayout={
			Button, layout_width='match_parent', layout_margin='5dp', background=newGradientDrawableLayout()
		}

		return table.copy(baseLayout, layout)
	end
	view=luajava.loadlayout( {
		LinearLayout, orientation='vertical', background=newGradientDrawableLayout( {
			color='#00000000'
		}
		), padding={
			'10dp', '20dp', '10dp', '20dp'
		}, {
			TextView, layout_width='match_parent', layout_height='wrap_content', layout_gravity='start', text=title, textSize='15sp', textColor='#FFFFFF', id=luajava.newId('标题')
		}, {
			LinearLayout, layout_width='wrap_content', layout_height='wrap_content', layout_gravity='start', orientation='vertical', {
				ImageView, layout_width=t[1]..'dp', layout_height=t[2]..'dp', gravity='start', src=url, id=luajava.newId('图片')
			}

		}, {
			EditText, layout_width='match_parent', layout_margin='5dp', hint='请输入验证码', id=luajava.newId('验证码'), background=newGradientDrawableLayout()
		}, newButtonLayout( {
			LinearLayout, layout_width='wrap_content', layout_height='wrap_content', color='#00000000', layout_gravity='end', {
				Button, layout_width='wrap_content', layout_height='wrap_content', text='换一个', id=luajava.newId('刷新'), background=newGradientDrawableLayout( {
					color='#00000000'
				}
				), onClick=function ()
					local
					function func()
						alert:dismiss()
						InputResult=1
					end
					luajava.startThread(func)
				end

			}, {
				Button, layout_width='wrap_content', layout_height='wrap_content', color='#00000000', text='确定', background=newGradientDrawableLayout( {
					color='#00000000'
				}
				), onClick=function ()
					local
					function func()
						alert:dismiss()
						InputResult=getVerification()
					end
					luajava.startThread(func)
				end

			},
		}
		),
	}
	)
	alert:setView(view)
	alert:setOnDismissListener(luajava.createProxy('android.content.DialogInterface$OnDismissListener', {
		onDismiss=function ()
			exit()
		end

	}
	))
	luajava.showAlert(alert)
	lock('join')
	if InputResult then

		return InputResult
	end

end
base64_decode=function (data)
	local b="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	data=string.gsub(data, '[^'..b..'=]', '')
	data=string.gsub(data, '.',
	function (x)
		if x=='=' then

			return ''
		end

		local r, f='', (b:find(x) or 0)-1
		for i=6, 1, -1 do
			r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0')
		end

		return r;
	end
	)
	data=string.gsub(data, '%d%d%d?%d?%d?%d?%d?%d?',
	function (x)
		if (#x~=8) then

			return ''
		end

		local c=0
		for i=1, 8 do
			c=c+(x:sub(i, i)=='1' and 2^(8-i) or 0)
		end

		return string.char(c)
	end
	)
	return data
end
Cloud.write=function (path, method, data)
	file_sky=io['open'](path, method)
	if (file_sky) then
		file_sky:write(data)
		io['close'](file_sky)
	end

end
Cloud.read=function (path)
	local tmp;
	file_sky=io['open'](path, 'r+')
	if (file_sky) then
		tmp=file_sky:read()
		tmp=tostring(tmp)
		io['close'](file_sky)
	end

	return tmp
end

function decode_unicode(str)
	local decoded_str=""
	local i=1
	while i<=#str do

		local char=string.sub(str, i, i)
		if char=="\\" and i<#str then

			local next_char=string.sub(str, i+1, i+1)
			if next_char=="u" then

				local hex=string.sub(str, i+2, i+5)
				local code=tonumber(hex, 16)
				decoded_str=decoded_str..utf8.char(code)
				i=i+6
				else
				decoded_str=decoded_str..char
				i=i+1
			end

			else
			decoded_str=decoded_str..char
			i=i+1
		end

	end

	return decoded_str
end

function calc_time(start_time)
	local end_time=os.clock()
	local elapsed_time=end_time-start_time
	return string.format("%.2f", elapsed_time)..' 秒'
end

function urldecode(url)
	return decode_unicode(string.deUrl(url))
end
tableToString=function (tbl)
	if type(tbl)=="table" then

		local str="{"
		local isFirst= true
		for k, v in pairs(tbl) do

			if not isFirst then
				str=str..", "
			end
			isFirst= false
			if type(k)=="number" then
				str=str.."["..k.."]"
				else
				str=str..k
			end
			str=str.." = "
			if type(v)=="string" then
				str=str..'"'..v..'"'
				else
				str=str..tableToString(v)
			end

		end
		str=str.."}"
		return str
		else

		return tostring(tbl)
	end

end
parseURLs=function (input)
	local urls={

	}

	local lines={

	}

	for line in input:gmatch("[^\r\n]+") do
		table.insert(lines, line)
	end

	for _, line in ipairs(lines) do

		local url, label=line:match("(%S+)%s+(%S+)$")
		if url and label then
			table.insert(urls, {
				url=url, label=label
			}
			)
		end

	end

	return urls
end
loadYunLuaGroup('httpByQn0RTmbpsGdcPcXyFHiZ+j9yFx3DxxSkp4F7359v1QWebl8zNeVRWD14e/+Ys1K2aoXXpRlfF5YBY7Z37wif7aVYS0WRpjm/80QcG/2cXcoJ63gwwlZflYffXBVY7FPNfV1EtzXVRp81WEqKGn9mcVQFJyKtV6VLwP0t2hJqQxmGUxdLtrudrkVYbGbol2ELc+RsZRd51a3pm6Cwmq16VRrc7mb4yLwEHNTkSIjabUrWNijxxgcxFAj74tcMr/gmrEQX6gFkGP54LZ1qv59Dc1x+mmBv69fE5tIxTeggEJqQ8Wi5iBwCwH+S3xtXNOrXkcobWXo/M57tcx1zqsEdL+cf+tIV3Z3gpJ/5tmwEK9EWo3z3m5/tjJtTZOWCsMlDKX/ci03')
encrypt=function (path, pre)
	func, error=load(file.read(path))
	if not func then

		return gg['alert2']('错误提示', error)
	end
	code=string.dump(func, true )

	local logo='\n\n\n落叶工具箱\n\n\n'
	code=string.gsub(code, '\x04\x00\x00\x00\x05\x00\x00\x00\x1E\x00\x80\x00\x1F\x00\x00\x00\x1F\x00\x80\x00', '\x02\x00\x00\x00\x05\x00\x00\x00\x1E\x00\x80\x00')
	if pre then
		file.write(path..'.lua', code)
	end
	gg['setVisible'](true)
	--print('文件保存到:'..path2)
	return code..logo
end

--========= 新加密全套依赖 =========
local Min_num = function(...)
	local arm = {...}
	local num = nil
	for i, v in pairs(arm) do
		if v ~= nil then
			if not num then num = v
				elseif num > v then num = v end
		end
	end
	return num
end

local rand_strs = {}
local function rand_str(len)
	len = len or 6
	local o = ""
	for i = 1, len do o = o .. string.char(math.random(128, 255)) end
	if rand_strs[o] then return rand_str(len + 1) end
	rand_strs[o] = 1
	return o
end

function Snum()
	local lmn = {1, 2, 3, 4, 2, 3, 4, 1, 3, 4, 2, 1, 4, 3, 2, 1, 1, 3, 4, 2, 1, 3, 2, 4, 2, 4, 3, 1, 2, 3, 1, 4, 2, 1, 3, 4, 2, 1, 4, 3}
	local vvv = math.random(1, 40)
	local kkk = math.random(0, 41)
	if kkk >= 1 and kkk <= 40 and kkk ~= vvv then else kkk = math.random(1, vvv) end
	return lmn[kkk]
end

function Tab(code)
	local key = {{208, 230, 156, 168}, {221, 253, 133, 165}, {225, 231, 137, 155}, {124, 23, 128, 188}}
	local two = ""
	code = {string.byte(code, 1, -1)}
	for i = 1, #code do
		local sumo, sumt = Snum(), Snum()
		local Key = math.random(0, 256)
		local twol = (code[i] ~ Key) + key[sumo][sumt] - key[sumt][sumo]
		twol = "{" .. sumo .. "," .. twol .. ",{" .. sumt .. ",V={U={" .. Key .. "}},}}"
		two = two .. "," .. twol
	end
	two = two:gsub("^,", "")
	return "{" .. two .. "}"
end

local _String = {}
local Str_ = {}
local function FuZhi(code)
	if code == "" then return "string.char()" end
	if _String[code] then return _String[code] end
	local Name = "Str_L['" .. rand_str() .. "']"
	Str_[#Str_ + 1] = Name .. "=" .. Tab(code)
	_String[code] = "(Lying__(" .. Name .. "))"
	return _String[code]
end

function Enc_Str(DATA, StrEnc)
	assert(type(StrEnc) == 'function', '请传入加密函数')
	local gr = {}
	repeat
		local s1, ss1, x1, xx1, n1, n2, str
		s1 = string.find(DATA, "\034")
		ss1 = string.find(DATA, "\039")
		x1 = string.find(DATA, "%[[=]*%[")
		xx1 = string.find(DATA, "%-%-")
		str = Min_num(s1, ss1, x1, xx1)
		if str == nil then break end
		if str == s1 then
			DATA = DATA:gsub("(.-)(\034.-\034)", function(t1, t2)
				gr[#gr + 1] = t1
				t2 = t2:gsub("\\\\", "\\092"):gsub("\\\034", "\\034")
				if t2:sub(-1) ~= "\034" then return t2 end
				local t3 = load("return " .. t2)
				if not t3 then gg.alert("\034加密失败\n" .. t2) os.exit() end
				gr[#gr + 1] = StrEnc(t3(), true)
				return ""
			end, 1)
			elseif str == ss1 then
			DATA = DATA:gsub("(.-)(\039.-\039)", function(t1, t2)
				gr[#gr + 1] = t1
				t2 = t2:gsub("\\\\", "\\092"):gsub("\\\039", "\\039")
				if t2:sub(-1) ~= "\039" then return t2 end
				local t3 = load("return " .. t2)
				if not t3 then gg.alert("\039加密失败\n" .. t2) os.exit() end
				gr[#gr + 1] = StrEnc(t3(), true)
				return ""
			end, 1)
			elseif str == x1 then
			local g1 = string.match(DATA, "%[([=]*)%[")
			DATA = DATA:gsub("(.-)(%[" .. g1 .. "%[.-%]" .. g1 .. "%])", function(t1, t2)
				gr[#gr + 1] = t1
				local t3 = load("return " .. t2)
				if not t3 then gg.alert("[[加密失败\n" .. t2) os.exit() end
				gr[#gr + 1] = StrEnc(t3(), true)
				return ""
			end, 1)
			elseif str == xx1 then
			local d1, d2, d3, d4 = string.find(DATA, "%-%-(%[([=]*)%[)")
			if d1 == xx1 then
				DATA = string.gsub(DATA, "(.-)%-%-%[" .. d4 .. "%[.-%]" .. d4 .. "%]", function(txt1)
					gr[#gr + 1] = txt1 return " "
				end, 1)
				else
				DATA = string.gsub(DATA, "(.-)%-%-[^\n]*", function(txt1)
					gr[#gr + 1] = txt1 return ""
				end, 1)
			end
			else
			break
		end
	until not str
	gr[#gr + 1] = DATA
	gr = table.concat(gr):gsub("return%s+end", "return 0\nend")
	gr = gr:gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]+", "")
	return gr
end

--========= 新加密主函数 =========
function NewEncrypt(path)
	-- 0. 读源码
	local src = io.open(path, "r"):read("*a")
	if not src then gg.alert("读取文件失败") return nil end

	-- 1. Enc_Str 字符串级加密
	Str_ = {} -- 清空上次随机表
	src = Enc_Str(src, FuZhi)

	-- 2. 拼解密器头
	local head = [=[
local Char__S = {}
for i = 0, 255 do Char__S[i] = string.char(i) Char__S[Char__S[i]] = i end
Char__S[#Char__S+1]={{{208,230,156,168},{221,253,133,165},{225,231,137,155},{124,23,128,188}}}
local function Lying__(code)
 local result = ""
 for i=1,#code do
   result=result..Char__S[((code[i][2]+Char__S[256][1][code[i][3][1]][code[i][1]]-Char__S[256][1][code[i][1]][code[i][3][1]])~code[i][3].V.U[1])]
 end
 return result
end
]=]
	src = head .. "\nlocal Str_L = {}\n" .. table.concat(Str_, "\n") .. src

	-- 3. 编译 + 二次 dump
	local f, err = load(src)
	if not f then gg.alert("加密失败\n" .. (err or "")) return nil end
	local code = string.dump(f, true)

	-- 4. 随机 NEWTABLE 序号（简单混淆）
	code = code:gsub("[^\n]*NEWTABLE[^\n]*", function(l)
		return l:gsub("(NEWTABLE v%d+) %d+ (%d+)", "%1 " .. math.random(200, 300) .. " %2")
	end)

	-- 5. 最终再 dump 一次
	return string.dump(load(code), true)
end



AccountLogin=function (User, Pass)
	if User then
		User='{"userName":"'..User..'","Password":"'..Pass..'","captchaCode":""}'
		Session=getHttpsRequest(Url..'/api/v3/user/session', nil , User)
		if Session['content']:match('code":(.-),')~='0' then
			gg['alert2']('登录失败', '凭证无效 '..Session['content']:match('msg":"(.-)"'))
			infoCgf['login']= nil
			gg['saveVariable'](infoCgf, cfgPath)
			return NetworkDiskLogin()
		end

		if Session['headers']['Set-Cookie'] then
			Cookie=Session['headers']['Set-Cookie'][1]
		end
		_Admin=table.json(Session['content'])
	end

	return _Admin, Cookie
end
if kg:match('Cloudreve(.-)Cloudreve') ~= 'k' then
	os['exit']()
end
Cloud.SettingIn=function ()
	Con=Cloud.Content(Url..'/api/v3/site/config')
	return table['json'](Con['content'])
end
Cloud.GetVerification=function ()
	loadingBox=getLoadingBox('正在加载验证码...')
	loadingBox['显示']()
	local Con=Cloud.Content(Url..'/api/v3/site/captcha')
	local a, b=string.find(Con['content'], '"data:image/png;base64,(.-)","msg"')
	local c=string.sub(Con['content'], a+23, b-7)
	local d=base64_decode(c)
	Cloud.write(gg['EXT_FILES_DIR']..'/image.png', 'w+', d)
	loadingBox['关闭']()
	return Con['headers']['Set-Cookie'][1]
end
Cloud.Registers=function (name, pass, captcha, _Cookie)
	if name then

		local Rename=[[{"userName":"]]..name..[[","Password":"]]..pass..[[","captchaCode":"]]..captcha..[["}]]
		local Con=getHttpsRequest(Url..'/api/v3/user', {
			['Cookie']=_Cookie
		}, Rename)
		code=Con['content']:match('code":(.-),')
		msg=Con['content']:match('msg":"(.-)"')
	end

	return code, msg
end
Cloud.EditNickname=function (name)
	if name then

		local Rename='{"nick":"'..name..'"}'
		return getHttpsRequest(Url..'/api/v3/user/setting/nick', {
			["Cookie"]=Cookie
		}, Rename, 'PATCH')
	end

end
Cloud.CreateFile=function (catalog, name)
	local Content='{"path":"'..catalog..'/'..name..'"}'
	local Con=getHttpsRequest(Url..'/api/v3/file/create', {
		["Cookie"]=Cookie
	}, Content)
	return Con
end
Cloud.CreateFolder=function (catalog, name, c)
	local Content='{"path":"'..catalog..'/'..name..'"}'
	if Content then
		Con=getHttpsRequest(Url..'/api/v3/directory', {
			["Cookie"]=c or Cookie
		}, Content, 'PUT')
	end

	return Con
end
Cloud.FileRenaming=function (id, name)
	if id then

		local Rename='{"action":"rename","src":{"dirs":[],"items":["'..id..'"]},"new_name":"'..name..'"}'
		return getHttpsRequest(Url..'/api/v3/object/rename', {
			["Cookie"]=Cookie
		}, Rename)
	end

end
Cloud.FolderRenaming=function (id, name)
	if id then

		local Rename='{"action":"rename","src":{"dirs":["'..id..'"],"items":[]},"new_name":"'..name..'"}'
		return getHttpsRequest(Url..'/api/v3/object/rename', {
			["Cookie"]=Cookie
		}, Rename)
	end

end
Cloud.DeleteFile=function (id, c)
	if id then

		local Rename=[[{"items":["]]..id..[["],"dirs":[],"force":false,"unlink":false}]]
		return getHttpsRequest(Url..'/api/v3/object', {
			["Cookie"]=c or Cookie
		}, Rename, 'DELETE')
	end

end
Cloud.DeleteFolder=function (id)
	if id then

		local Rename='{"items":[],"dirs":["'..id..'"]}'
		return getHttpsRequest(Url..'/api/v3/object', {
			["Cookie"]=Cookie
		}, Rename, 'DELETE')
	end

end
Cloud.StraightChain=function (id)
	if id then

		local Rename='{"items":["'..id..'"]}'
		local Content=getHttpsRequest(Url..'/api/v3/file/source', {
			["Cookie"]=Cookie
		}, Rename)
		local url=string['urlCode'](Content['content']:match('url":"(.-)"'), 'de')
		return url
	end

end
Cloud.GetFileContent=function (id)
	if id then

		local Url=Url..'/api/v3/file/content/'..id
		Content=getHttpsRequest(Url, {
			["Cookie"]=Cookie
		}, nil , 'GET')['content']
	end

	return Content
end
Cloud.EditFile=function (id, Content)
	if Content then

		local Url=Url..'/api/v3/file/update/'..id
		return getHttpsRequest(Url, {
			["Cookie"]=Cookie
		}, Content, 'PUT')
	end

end
Cloud.getDirectory=function (name, c)
	if name then
		directory=table.json(getHttpsRequest(Url..'/api/v3/directory/'..name, {
			['Cookie']=c or Cookie
		}, nil , 'GET')['content'])
	end

	return directory
end
Cloud.getMemory=function ()
	if name then
		directory=table.json(getHttpsRequest(Url..'/api/v3/user/storage', {
			['Cookie']=Cookie
		}, nil , 'GET')['content'])
	end
	return directory
end


Cloud.FileInformation=function (id)
	if name then
		directory=table.json(getHttpsRequest(Url..'/api/v3/object/property/'..id..'?trace_root=false&is_folder=false', {
			['Cookie']=Cookie
		}, nil , 'GET')['content'])
	end
	return directory
end


activate = function(key)
	directory=table.json(getHttpsRequest(Url..'/api/v3/vas/redeem/'..key, {
		['Cookie']=Cookie
	}, nil, 'POST')['content'])
	return directory
end

Cloud.FolderRenaming=function(id, name)
	if id then
		Rename='{"action":"rename","src":{"dirs":["'..id..'"],"items":[]},"new_name":"'..name..'"}'
		return Cloud:Request(Url..'/api/v3/object/rename', {
			['Cookie']=Cookie
		}, Rename)
	end
end

OrdinaryUpload=function (path, File, name, policy, id)
	if File then

		local Rename='{"path":"'..path..'","size":'..#File..',"name":"'..name..'","policy_id":"'..policy..'","last_modified":1686367192253}'
		local Content=getHttpsRequest(Url..'/api/v3/file/upload', {
			["Cookie"]=Cookie
		}, Rename, 'PUT')
		local code=Content['content']:match('code":(.-),')
		if code=='40004' then

			local alert=gg['alert']('文件已存在，是否覆盖？\nTips: 覆盖文件将导致之前的直链无法使用！', '覆盖', '取消')
			if alert==1 then
				Cloud.DeleteFile(id)
				local Security=Cloud.Security(4)
				local Code=gg['prompt']( {
					'请输入安全码: '..Security
				}, {
					''
				}, {
					'text'
				}
				)
				if Code then

					if Code[1]==Security then

						return OrdinaryUpload(path, File, name, policy, id)
						else
						gg['alert']('安全码输入错误！')
					end

				end

				else

				return
			end

		end

		local sessionID=Content['content']:match('sessionID":"(.-)"')
		return getHttpsRequest(Url..'/api/v3/file/upload/'..sessionID..'/0', {
			["Cookie"]=Cookie
		}, File)
	end

end
UploadFile=function (path, File, name, policyid, id)
	if File then
		-- File 参数现在已经是拼接后的内容（包含前置函数）
		local Rename='{"path":"'..path..'","size":'..#File..',"name":"Script.lua","policy_id":"'..policyid..'","last_modified":1686367192253}'
		
		-- 先删除旧的 Script.lua
		content=Cloud.getDirectory('云更新/'..id)
		for i=0, #content['data']['objects'] do
			if content['data']['objects'][i]['name']=='Script.lua' then
				local old_id=content['data']['objects'][i]['id']
				Cloud.DeleteFile(old_id)
				break
			end
		end

		local Content=getHttpsRequest(Url..'/api/v3/file/upload', {
			["Cookie"]=Cookie
		}, Rename, 'PUT')
		local sessionID=Content['content']:match('sessionID":"(.-)"')
		getHttpsRequest(Url..'/api/v3/file/upload/'..sessionID..'/0', {
			["Cookie"]=Cookie
		}, File)  -- 直接上传 File（已包含前置函数）
		
		content=Cloud.getDirectory('云更新/'..id)
		for i=0, #content['data']['objects'] do
			if content['data']['objects'][i]['name']=='Url.ini' then
				ini=content['data']['objects'][i]['id']
			end
		end

		for i=0, #content['data']['objects'] do
			if content['data']['objects'][i]['name']=='Script.lua' then
				ID=content['data']['objects'][i]['id']
			end
		end

		for i=0, #content['data']['objects'] do
			if content['data']['objects'][i]['name']=='Update.ini' then
				date1id=content['data']['objects'][i]['id']
			end
		end

		local Filex=Cloud.FileInformation(date1id)
		update='return {\n	[\'date\']=\''..Cloud.iso8601(Filex['data']['query_date'])..'\',\n	[\'url\']=\''..urldecode(Cloud.StraightChain(ini, id))..'\',\n	[\'id\']=\''..date1id..'\',\n	[\'name\']=\''..name..'\'\n}'
		Cloud.EditFile(date1id, update)
		txt='pcall(load(gg.makeRequest("'..urldecode(Cloud.StraightChain(ID, id))..'").content))'
		Cloud.write(gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/interlinkage.cfg', 'w+', txt)
		Cloud.EditFile(ini, encrypt(gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/interlinkage.cfg'))
		
		-- ========== 显示更新成功信息（带文件名称和大小）==========
		local fileSize = bytes(#File)  -- 使用你原有的 bytes 函数转换大小
		return gg['alert']('更新成功\n\n文件名称：'..name..'\n文件大小：'..fileSize..'\n耗时：'..calc_time(time))
	end
end


zhang = function()
	local A = gg.prompt({'选择脚本:'}, {gg.getFile()}, {'file'})
	if not A then
		return os.exit()
	end
	local file = io.open(A[1])
	if not file then
		os.exit()
	end
	local data = file:read('*a')
	file:close()
	b64_chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

	function baseenc(data)
		local encoded = ""
		local padding = ""

		-- 填充数据，使其长度为 3 的倍数
		while #data % 3 ~= 0 do
			data = data .. "\0"
			padding = padding .. "="
		end

		for i = 1, #data, 3 do
			local b1 = data:byte(i)
			local b2 = data:byte(i + 1)
			local b3 = data:byte(i + 2)

			local combined = (b1 << 16) + (b2 << 8) + b3

			encoded = encoded ..
			b64_chars:sub(((combined >> 18) & 0x3F) + 1, ((combined >> 18) & 0x3F) + 1) ..
			b64_chars:sub(((combined >> 12) & 0x3F) + 1, ((combined >> 12) & 0x3F) + 1) ..
			b64_chars:sub(((combined >> 6) & 0x3F) + 1, ((combined >> 6) & 0x3F) + 1) ..
			b64_chars:sub((combined & 0x3F) + 1, (combined & 0x3F) + 1)
		end

		return encoded:sub(1, #encoded - #padding)
	end
	data=baseenc(data)

	data="httpB"..data

	AE="--欢迎使用落叶工具箱文件转内置代码\n--感谢您对落叶科技的支持与信任\nloadYunLuaGroup('"..data.."')"
	local path = A[1] .. '-[内置代码].lua'
	io.open(path, 'w'):write(AE):close()
	gg.alert('内置成功\n\n文件为:' .. path)
end

local countdownFile = "/storage/emulated/0/落叶工具箱/countdown.txt"
local function readDeadline()
	local f = io.open(countdownFile, "r")
	if not f then return 0 end
	local t = tonumber(f:read("*a"))
	f:close()
	return t or 0
end

local function writeDeadline(t)
	local f = io.open(countdownFile, "w")
	if f then
		f:write(tostring(t))
		f:close()
	end
end


local function leftTimeStr()
	local deadline = readDeadline()
	local now = os.time()
	if deadline <= now then
		deadline = os.time() + 30*24*3600
		writeDeadline(deadline)
	end

	local left = deadline - now
	local day = math.floor(left / 86400)
	left = left % 86400
	local hour = math.floor(left / 3600)
	left = left % 3600
	local min = math.floor(left / 60)
	return string.format("时间仅剩 %d 天 %d 小时 %d 分钟", day, hour, min)
end

function netStatus()
	local url = "https://www.baidu.com"
	local timeoutMs = 3000
	local excellentMs = 500

	local t0 = os.clock()
	local resp = gg.makeRequest(url, nil, nil, timeoutMs)
	local elapsed = (os.clock() - t0) * 1000

	if not resp then
		return "无网络"
	end
	if resp.statusCode == nil then
		return "网络超时"
	end
	if resp.statusCode ~= 200 or #resp.content == 0 then
		return "网络异常（"..tostring(resp.statusCode).."）"
	end

	-- 能连上再分档
	if elapsed <= excellentMs then
		return "网络优秀"
		else
		return "网络良好"
	end
end


local wefi = netStatus()

EmCode=function(int)
	gg['copyText'](int)
	gg['prompt']({'提示', '链接'}, {'请把下文链接复制粘贴至下一个窗口的输入框中', int}, {'text', 'text'})
	loadYunLua("httpH1B4C7561520101040404080019930D0A1A0A0000000000000000000104090000000100000006000000414000004640000081800000C1C000005D0080011D4000001F008000040000000406000000453F3E0D4300040B000000592236076E270F1F360500046C0000005D3923130D7D4E23220A4F46540D1C3D5A0D2B44410B23211A0447552C1B3F151A2A3217186352666C11115059000C7D1D172D0B1D033426084039353C1A291550222D507A162D1D312019757B24051922143276041F3A057340054A051A37485028163612612576702551000421000000000F112004112566725D59017A435E17324D07012C5F657F0441413973436048000000000001000000010000000000000000000000000000000000")
	return gg.getClipboard()
end




function HY()
	local TEN_MB = 15 * 1024 * 1024
	local TWENTY_MB = 50 * 1024 * 1024
	local FIFTY_MB = 250 * 1024 * 1024

	if total > FIFTY_MB then
		gg.alert("权限等级：尊享会员\n欢迎您的使用")
		elseif total > TWENTY_MB then
		gg.alert("权限等级：荣耀会员\n欢迎您的使用")
		elseif total > TEN_MB then
		gg.alert("权限等级：内测用户\n欢迎您的使用")
		else
		gg.alert("权限等级：普通用户\n欢迎您的使用")
	end
end


function getUserLimit()
	local lvl
	if total > 250*1024*1024 then lvl = "尊享会员"
		elseif total > 50*1024*1024 then lvl = "荣耀会员"
		elseif total > 15*1024*1024 then lvl = "内测用户"
		else lvl = "普通用户"
	end

	local url = 'https://wp.luoyekj.top/maxNew.php?level=' .. lvl:gsub(' ','%%20')
	local ok, resp = pcall(gg.makeRequest, url)
	if not ok or not resp or resp.code ~= 200 then
		gg.toast('网络异常，请联系管理员')
		return lvl
	end

	local _, js = pcall(table.json, resp.content)
	return lvl, tonumber(js and js.max_new)
end

local BB = gg.makeRequest("https://www.luoyekj.top/view.php?slug=444&raw=1").content

local Gk = gg.makeRequest("https://www.luoyekj.top/view.php?slug=cvv&raw=1").content


local Rq = "2026-1-20 12:30"


Url='https://www.luoyewp.icu'--网址
local logo='----------------------'
--=function (z1, m1, m2)
function Cloud:Json(json)
	return JSON(json)
end



user = {
	data = {
	--配置路径
	  cfg = gg['EXT_FILES_DIR']..'/',
	}
}



getCode = function()
	local ret = http.get(Url..Api.captcha)
	return {
		ret.content,
		ret.headers['Set-Cookie'][1]
	}
end

--验证码Cookie
imageCode = function()
	local code = getCode()
	a, b = string.find(code[1], '"data:image/png;base64,(.-)","msg"')
	c = string.sub(code[1], a + 23, b - 7)
	file.write(user.data.cfg..'image', base64.decode('\''..c..'\''))
	return code[2], user.data.cfg..'image'
end

--注册接口
registered = function(name, pass, captcha, Cookie)
	if not captcha then
		captcha = ''
	end
	return Cloud:Json(http.post(Url..Api.user, {
		['Cookie'] = Cookie
	}, '{"userName":"'..name..'","Password":"'..pass..'","captchaCode":"'..captcha..'"}').content)
end




Cloud.Registered_account = function()

	Input_tbl = nil

	:: start ::
	
	code_cookie = imageCode()
	
	local Input = regui(user.data.cfg..'image', Input_tbl, {95, 30})
	if Input then
		if Input[1] == 'true' then
			Input_tbl = {
				Input[2].mail,
				Input[2].pass,
				Input[2]['repeat-pass'],
				'',
			}
			goto start
		elseif Input[1] == 'false' then
			return
		else
			if Input.pass ~= Input['repeat-pass'] then
				gg.alert2('error', '两次密码不一致!!!')
				Input_tbl = {
					Input.mail,
					Input.pass,
					Input['repeat-pass'],
					'',
				}
				goto start
			end
			local judge = registered(Input.mail, Input.pass, Input.code, code_cookie)
			if judge.code == 40026 then
				gg.alert2('error', '验证码错误!!!')
				Input_tbl = {
					Input.mail,
					Input.pass,
					Input['repeat-pass'],
					'',
				}
				goto start
			elseif judge.code == 40001 then
				gg.alert2('error', '检查邮箱格式是否正确')
				Input_tbl = {
					Input.mail,
					Input.pass,
					Input['repeat-pass'],
					'',
				}
				goto start
			elseif judge.code == 0 then
				gg.alert2('success', '注册成功!')
				--[[
				local login = login({Input.mail, Input.pass})
				if not login then
					gg.alert2(title, '自动登录失败,请稍后手动添加账号')
					return
				end
				table.insert(GetObj.data.localdata.user[Url], {
					Input.mail,
					Input.pass,
					login.json.data.nickname,
					login.cookie[1],
					Cloud.iso8601(login.json.data.created_at),
					login.json.data.group.name,
					login.json.data.id
				})
				config.set(Obj_name, GetObj)
				--]]
			elseif judge.code == 203 or judge.code == 40033 then
				while true do
					if gg['isVisible'](true) then
						alert = gg.alert2('已发送激活邮件到您的电子邮箱', '邮件预计5分钟内到达,期间请勿重新注册或者退出,如果不存在则查看一下垃圾箱,如果10分钟后仍未收到,请重新注册', '已收到邮件', '点击我隐藏') 
							if alert == 2 then
								gg['setVisible'](false)
							elseif alert == 1 then
							    gg['alert2']('提示','点击"激活账户"即可成功注册账号,如果您切换了网盘,方式可能有所不同哦')
							    break
							--[[
								while true do
									if gg['isVisible'](true) then
										local prompt = gg.prompt({'请输入激活链接'}, {''}, {'tezt'})
										if prompt then
											http.get(prompt[1])
											return
										else
											gg['setVisible'](false)
										end
									end
								end
							--]]
							end
						gg['setVisible'](false)
					end
				end
			else
				Input_tbl = {
					Input.mail,
					Input.pass,
					Input['repeat-pass'],
					'',
				}
				gg.alert2('error', judge.code..'\n'..http.get(Api.translat..judge.msg).content..'\n'..judge.msg)
				goto start
			end
		end
	end
end

--注册账号框
regui = function(url, cont, t)

	tem_pic = nil

	:: main ::
	if not cont then
		cont = {}
		for i = 1, 4 do
			table.insert(cont, '')
		end
	end

	InputResult=nil
	local lock = luajava.getBlock()
	local alert = luajava.newAlert()
	luajava.post(function()
		alert = alert:create()
	end)

	local function getVerification(name)
		local editText = luajava.getIdView(name)
		if not isUserdata(editText) then
			gg.alert(string.format('%s-控件不存在', name))
			return
		end
		return editText:getText()
	end

	local function exit()
		alert:dismiss()
		lock('end')
	end

	-- 秋日落叶配色方案
	local colors = {
		bg = '#FFF8E7',           -- 暖米色背景
		cardBg = '#FFFFFF',       -- 卡片白
		primary = '#D2691E',      -- 巧克力橙（主色）
		secondary = '#CD853F',    -- 秘鲁色
		accent = '#FF8C00',       -- 深橙色
		leafRed = '#C75B39',      -- 秋叶红
		leafGold = '#DAA520',     -- 金叶色
		leafBrown = '#8B4513',    --  saddle棕
		textDark = '#4A3728',     -- 深褐文字
		textHint = '#A0826D',     -- 浅褐提示
		divider = '#E8D5C4'       -- 分隔线
	}

	local function newGradientDrawableLayout(layout)
		local baseLayout = {
			GradientDrawable,
			cornerRadius = '12dp',
			color = colors.cardBg,
			strokeWidth = '1dp',
			strokeColor = colors.divider
		}
		return table.copy(baseLayout, layout)
	end

	local function newButtonLayout(layout)
		local baseLayout = {
			Button,
			layout_width = 'match_parent',
			layout_margin = '6dp',
			background = newGradientDrawableLayout()
		}
		return table.copy(baseLayout, layout)
	end

	
	local leafDecor = '🍂'
	local mapleLeaf = '🍁'

	view = luajava.loadlayout({
		LinearLayout,
		orientation = 'vertical',
		background = newGradientDrawableLayout({
			color = colors.bg,
			cornerRadius = '20dp',
			strokeWidth = '0dp'
		}),
		padding = {'16dp', '20dp', '16dp', '20dp'},
		
		-- 顶部装饰栏
		{
			LinearLayout,
			layout_width = 'match_parent',
			layout_height = '4dp',
			background = newGradientDrawableLayout({
				color = colors.leafRed,
				cornerRadius = '2dp'
			})
		},
		
		-- Logo区域带落叶装饰
		{
			LinearLayout,
			orientation = 'horizontal',
			layout_gravity = 'center',
			layout_marginTop = '10dp',
			layout_marginBottom = '15dp',
			{
				TextView,
				text = mapleLeaf,
				textSize = '24sp',
				layout_marginEnd = '8dp'
			},
			{
				ImageView,
				layout_width = '200dp',
				layout_height = '50dp',
				background = newGradientDrawableLayout({
					color = '#00000000',
					cornerRadius = '8dp'
				}),
				src = 'https://cs.luoyewp.icu/logo/luoye1.jpg',
				scaleType = 'fitCenter'
			},
			{
				TextView,
				text = leafDecor,
				textSize = '24sp',
				layout_marginStart = '8dp'
			}
		},
		
		-- 标题带秋叶渐变感
		{
			LinearLayout,
			layout_gravity = 'center',
			layout_marginBottom = '20dp',
			background = newGradientDrawableLayout({
				color = colors.primary,
				cornerRadius = '20dp'
			}),
			padding = {'20dp', '8dp', '20dp', '8dp'},
			{
				TextView,
				text = '落叶云更注册 ' .. leafDecor,
				textColor = '#FFFFFF',
				textSize = '16sp',
				textStyle = 'bold'
			}
		},
		
		-- 输入框容器带落叶边距
		{
			LinearLayout,
			orientation = 'vertical',
			layout_marginBottom = '10dp',
			background = newGradientDrawableLayout({
				color = colors.cardBg,
				cornerRadius = '16dp',
				strokeWidth = '2dp',
				strokeColor = colors.divider
			}),
			padding = {'12dp', '12dp', '12dp', '12dp'},
			
			-- 邮箱输入
			{
				LinearLayout,
				layout_gravity = 'start',
				layout_marginBottom = '12dp',
				{
					TextView,
					text = leafDecor,
					textSize = '18sp',
					layout_gravity = 'center',
					layout_marginEnd = '8dp'
				},
				{
					EditText,
					layout_width = '0dp',
					layout_weight = 1,
					layout_height = '45dp',
					background = newGradientDrawableLayout({
						color = '#FAF0E6',
						cornerRadius = '8dp',
						strokeWidth = '0dp'
					}),
					hint = '输入邮箱      ',
					text = tostring(cont[1]),
					textColor = colors.textDark,
					textSize = '14sp',
					hintTextColor = colors.textHint,
					padding = {'12dp', '0dp', '12dp', '0dp'},
					id = luajava.newId('电子邮箱'),
					drawableLeft = 'http://oss.angin.cn/logo/logo/邮箱4.png'
				}
			},
			
			-- 密码输入
			{
				LinearLayout,
				layout_gravity = 'start',
				layout_marginBottom = '12dp',
				{
					TextView,
					text = leafDecor,
					textSize = '18sp',
					layout_gravity = 'center',
					layout_marginEnd = '8dp'
				},
				{
					EditText,
					layout_width = '0dp',
					layout_weight = 1,
					layout_height = '45dp',
					background = newGradientDrawableLayout({
						color = '#FAF0E6',
						cornerRadius = '8dp',
						strokeWidth = '0dp'
					}),
					hint = '输入密码    ',
					text = tostring(cont[2]),
					textColor = colors.textDark,
					textSize = '14sp',
					hintTextColor = colors.textHint,
					padding = {'12dp', '0dp', '12dp', '0dp'},
					id = luajava.newId('密码'),
					inputType = 'textPassword'
				}
			},
			
			-- 重复密码
			{
				LinearLayout,
				layout_gravity = 'start',
				layout_marginBottom = '12dp',
				{
					TextView,
					text = leafDecor,
					textSize = '18sp',
					layout_gravity = 'center',
					layout_marginEnd = '8dp'
				},
				{
					EditText,
					layout_width = '0dp',
					layout_weight = 1,
					layout_height = '45dp',
					background = newGradientDrawableLayout({
						color = '#FAF0E6',
						cornerRadius = '8dp',
						strokeWidth = '0dp'
					}),
					hint = '重复密码    ',
					text = tostring(cont[3]),
					textColor = colors.textDark,
					textSize = '14sp',
					hintTextColor = colors.textHint,
					padding = {'12dp', '0dp', '12dp', '0dp'},
					id = luajava.newId('重复密码'),
					inputType = 'textPassword'
				}
			},
			
			-- 验证码行
			{
				LinearLayout,
				layout_gravity = 'start',
				{
					TextView,
					text = mapleLeaf,
					textSize = '18sp',
					layout_gravity = 'center',
					layout_marginEnd = '8dp'
				},
				{
					EditText,
					layout_width = '0dp',
					layout_weight = 1,
					layout_height = '45dp',
					background = newGradientDrawableLayout({
						color = '#FFFACD',
						cornerRadius = '8dp',
						strokeWidth = '0dp'
					}),
					hint = '输入右图验证码',
					text = tostring(cont[4]),
					textColor = colors.leafRed,
					textSize = '14sp',
					hintTextColor = colors.textHint,
					padding = {'12dp', '0dp', '12dp', '0dp'},
					id = luajava.newId('验证码')
				},
				{
					ImageView,
					layout_width = t[1]..'dp',
					layout_height = t[2]..'dp',
					layout_gravity = 'center',
					layout_marginStart = '8dp',
					background = newGradientDrawableLayout({
						cornerRadius = '6dp',
						strokeWidth = '1dp',
						strokeColor = colors.divider
					}),
					src = tem_pic or url,
					scaleType = 'fitCenter'
				}
			}
		},
		
		-- 按钮区域带秋叶风格
		newButtonLayout({
			LinearLayout,
			layout_width = 'match_parent',
			layout_gravity = 'end',
			layout_marginTop = '10dp',
			{
				Button,
				layout_width = '0dp',
				layout_weight = 1,
				layout_height = '42dp',
				text = leafDecor .. ' 刷新',
				textColor = colors.secondary,
				textSize = '13sp',
				background = newGradientDrawableLayout({
					color = '#FFF5EE',
					cornerRadius = '10dp',
					strokeWidth = '1dp',
					strokeColor = colors.secondary
				}),
				onClick = function()
					InputResult = {
						'true', 
						{
							['mail'] = tostring(getVerification('电子邮箱')),
							['pass'] = tostring(getVerification('密码')),
							['repeat-pass'] = tostring(getVerification('重复密码')),
							['code'] = tostring(getVerification('验证码'))
						}
					}
					alert:dismiss()
				end
			},
			{
				Button,
				layout_width = '0dp',
				layout_weight = 1,
				layout_height = '42dp',
				layout_marginStart = '8dp',
				layout_marginEnd = '8dp',
				text = stamp2 or 'Angin',
				textColor = colors.leafGold,
				textSize = '13sp',
				background = newGradientDrawableLayout({
					color = '#FFFAF0',
					cornerRadius = '10dp',
					strokeWidth = '1dp',
					strokeColor = colors.leafGold
				}),
				onClick = function()
					ck = {'不要戳啦ヽ(`Д´)ﾉ', '嘤嘤嘤～', '好啦好啦', '秋叶飘飘~'}
					uuid = math['random'](1, #ck)
					gg.toast('不要戳啦ヽ(`Д´)ﾉ')
					stamp = true
					stamp2 = ck[uuid]
					alert:dismiss()
				end
			},
			{
				Button,
				layout_width = '0dp',
				layout_weight = 1,
				layout_height = '42dp',
				text = '取消',
				textColor = colors.textDark,
				textSize = '13sp',
				background = newGradientDrawableLayout({
					color = '#F5F5DC',
					cornerRadius = '10dp',
					strokeWidth = '1dp',
					strokeColor = colors.divider
				}),
				onClick = function()
					InputResult = {'false'}
					alert:dismiss()
				end
			},
			{
				Button,
				layout_width = '0dp',
				layout_weight = 1.2,
				layout_height = '42dp',
				layout_marginStart = '8dp',
				text = '确定 ' .. mapleLeaf,
				textColor = '#FFFFFF',
				textSize = '14sp',
				textStyle = 'bold',
				background = newGradientDrawableLayout({
					color = colors.leafRed,
					cornerRadius = '10dp',
					strokeWidth = '0dp'
				}),
				onClick = function()
					local function func()
						alert:dismiss()
						InputResult = {
							['mail'] = tostring(getVerification('电子邮箱')),
							['pass'] = tostring(getVerification('密码')),
							['repeat-pass'] = tostring(getVerification('重复密码')),
							['code'] = tostring(getVerification('验证码'))
						}
					end
					luajava.startThread(func)
				end
			}
		}),
		
		-- 底部装饰条
		{
			LinearLayout,
			layout_width = 'match_parent',
			layout_height = '3dp',
			layout_marginTop = '15dp',
			background = newGradientDrawableLayout({
				color = colors.leafGold,
				cornerRadius = '2dp'
			})
		}
	})
	
	alert:setView(view)
	
	alert:setOnDismissListener(luajava.createProxy('android.content.DialogInterface$OnDismissListener', {
		onDismiss = function()
			exit()
		end
	}))
	
	luajava.showAlert(alert)
	
	lock('join')
	
	if stamp then
		stamp = nil
		goto main
	end
	
	stamp2 = nil
	
	if InputResult then
		return InputResult
	end
end


Api = {

	captcha = '/api/v3/site/captcha',
	
	 user = '/api/v3/user',
}


function regui_login()
    local InputResult = nil
    local lock = luajava.getBlock()
    local alert = luajava.newAlert()
    
    luajava.post(function()
        alert = alert:create()
    end)

    local function getVerification(name)
        local editText = luajava.getIdView(name)
        if not isUserdata(editText) then
            gg.alert(string.format('%s-控件不存在', name))
            return
        end
        return editText:getText()
    end

    local function exit()
        alert:dismiss()
        lock('end')
    end

    -- 秋日落叶配色
    local colors = {
        bg = '#FFF8E7',
        cardBg = '#FFFFFF',
        primary = '#D2691E',
        secondary = '#CD853F',
        accent = '#FF8C00',
        leafRed = '#C75B39',
        leafGold = '#DAA520',
        leafBrown = '#8B4513',
        textDark = '#4A3728',
        textHint = '#A0826D',
        divider = '#E8D5C4'
    }

    local function newGradientDrawableLayout(layout)
        local baseLayout = {
            GradientDrawable,
            cornerRadius = '12dp',
            color = colors.cardBg,
            strokeWidth = '1dp',
            strokeColor = colors.divider
        }
        return table.copy(baseLayout, layout)
    end

    local leafDecor = '🍂'
    local mapleLeaf = '🍁'

    local view = luajava.loadlayout({
        LinearLayout,
        orientation = 'vertical',
        background = newGradientDrawableLayout({
            color = colors.bg,
            cornerRadius = '20dp',
            strokeWidth = '0dp'
        }),
        padding = {'20dp', '24dp', '20dp', '24dp'},
        
        -- 顶部装饰条
        {
            LinearLayout,
            layout_width = 'match_parent',
            layout_height = '4dp',
            background = newGradientDrawableLayout({
                color = colors.leafRed,
                cornerRadius = '2dp'
            })
        },
        
        -- 标题区域
        {
            LinearLayout,
            orientation = 'vertical',
            layout_gravity = 'center',
            layout_marginTop = '15dp',
            layout_marginBottom = '20dp',
            {
                TextView,
                text = mapleLeaf .. ' 添加账号 ' .. leafDecor,
                textSize = '20sp',
                textColor = colors.leafRed,
                textStyle = 'bold',
                layout_gravity = 'center'
            },
            {
                TextView,
                text = '欢迎使用，请添加您的账号',
                textSize = '12sp',
                textColor = colors.textHint,
                layout_marginTop = '6dp',
                layout_gravity = 'center'
            }
        },
        
        -- 输入框容器
        {
            LinearLayout,
            orientation = 'vertical',
            background = newGradientDrawableLayout({
                color = colors.cardBg,
                cornerRadius = '16dp',
                strokeWidth = '2dp',
                strokeColor = colors.divider
            }),
            padding = {'16dp', '16dp', '16dp', '16dp'},
            
            -- 账号输入
            {
                LinearLayout,
                layout_gravity = 'start',
                layout_marginBottom = '16dp',
                {
                    TextView,
                    text = leafDecor,
                    textSize = '20sp',
                    layout_gravity = 'center',
                    layout_marginEnd = '10dp'
                },
                {
                    EditText,
                    layout_width = '0dp',
                    layout_weight = 1,
                    layout_height = '48dp',
                    background = newGradientDrawableLayout({
                        color = '#FAF0E6',
                        cornerRadius = '10dp',
                        strokeWidth = '0dp'
                    }),
                    hint = '请输入账号',
                    text = tostring(z1 or ''),
                    textColor = colors.textDark,
                    textSize = '15sp',
                    hintTextColor = colors.textHint,
                    padding = {'14dp', '0dp', '14dp', '0dp'},
                    id = luajava.newId('账号')
                }
            },
            
            -- 分隔线
            {
                LinearLayout,
                layout_width = 'match_parent',
                layout_height = '1dp',
                background = colors.divider,
                layout_marginBottom = '16dp'
            },
            
            -- 密码输入
            {
                LinearLayout,
                layout_gravity = 'start',
                {
                    TextView,
                    text = mapleLeaf,
                    textSize = '20sp',
                    layout_gravity = 'center',
                    layout_marginEnd = '10dp'
                },
                {
                    EditText,
                    layout_width = '0dp',
                    layout_weight = 1,
                    layout_height = '48dp',
                    background = newGradientDrawableLayout({
                        color = '#FAF0E6',
                        cornerRadius = '10dp',
                        strokeWidth = '0dp'
                    }),
                    hint = '请输入密码',
                    text = tostring(m1 or ''),
                    textColor = colors.textDark,
                    textSize = '15sp',
                    hintTextColor = colors.textHint,
                    padding = {'14dp', '0dp', '14dp', '0dp'},
                    id = luajava.newId('密码'),
                    inputType = 'textPassword'
                }
            }
        },
        
        -- 按钮区域
        {
            LinearLayout,
            orientation = 'horizontal',
            layout_width = 'match_parent',
            layout_marginTop = '20dp',
            {
                Button,
                layout_width = '0dp',
                layout_weight = 1,
                layout_height = '46dp',
                text = '取消',
                textColor = colors.textDark,
                textSize = '14sp',
                background = newGradientDrawableLayout({
                    color = '#F5F5DC',
                    cornerRadius = '12dp',
                    strokeWidth = '1dp',
                    strokeColor = colors.divider
                }),
                onClick = function()
                    InputResult = {'false'}
                    alert:dismiss()
                end
            },
            {
                LinearLayout,
                layout_width = '12dp',
                layout_height = '0dp'
            },
            {
                Button,
                layout_width = '0dp',
                layout_weight = 1.2,
                layout_height = '46dp',
                text = '登录 ' .. mapleLeaf,
                textColor = '#FFFFFF',
                textSize = '15sp',
                textStyle = 'bold',
                background = newGradientDrawableLayout({
                    color = colors.leafRed,
                    cornerRadius = '12dp',
                    strokeWidth = '0dp'
                }),
                onClick = function()
                    local function func()
                        alert:dismiss()
                        InputResult = {
                            ['mail'] = tostring(getVerification('账号')),
                            ['pass'] = tostring(getVerification('密码'))
                        }
                    end
                    luajava.startThread(func)
                end
            }
        },
        
        -- 底部装饰
        {
            LinearLayout,
            layout_width = 'match_parent',
            layout_height = '3dp',
            layout_marginTop = '20dp',
            background = newGradientDrawableLayout({
                color = colors.leafGold,
                cornerRadius = '2dp'
            })
        }
    })
    
    alert:setView(view)
    
    alert:setOnDismissListener(luajava.createProxy('android.content.DialogInterface$OnDismissListener', {
        onDismiss = function()
            exit()
        end
    }))
    
    luajava.showAlert(alert)
    lock('join')
    
    return InputResult
end 





OutsideCloudChain=function ()
	owner={

	}

:: check ::
	directory=Cloud.getDirectory('云外链')
	if directory['msg']=='Path not exist' then
		Cloud.CreateFolder('/', '云外链/')
		goto check
	end
	policyid=directory['data']['policy']['id']
	owner[#owner+1]=logo..'\n上传文件'
	if directory['data']['objects'][0] then
		owner[#owner+1]='删除文件'
	end
	owner[#owner+1]='返回程序\n'..logo
	if directory['data']['objects'][0] then

		for i=0, #directory['data']['objects'] do
			owner[#owner+1]='\n文件名称：'..directory['data']['objects'][i]['name']..'\n文件大小：'..bytes(directory['data']['objects'][i]['size']..'.0')..'\n上传时间：'..Cloud.iso8601(directory['data']['objects'][i]['create_date'])
		end

	end

	while true do

		if gg['isVisible']( true ) then

			local C1=gg['choice'](owner, nil , '・用户账号：'..nickname..'\n・用户昵称：'..user_name..'\n・文件数量：'..(#directory['data']['objects']+1))
			if C1 then

				if owner[C1]==logo..'\n上传文件' then
					local lvl, maxCnt = getUserLimit()
					local appCo = #directory['data']['objects']+1
					if appCo >= maxCnt then
						gg.alert('・当前等级：'..lvl..'\n・最多可上传：'..maxCnt..' 个文件\n如需更多请升级权限等级！')
						return
					end
					filePath=gg['getFile']()
					cfgPath=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/RLupload.cfg'
					cfgFile, infoCgf=loadfile(cfgPath), nil
					if cfgFile then
						infoCgf=cfgFile()
						cfgFile= nil
					end

					if not infoCgf then
						infoCgf={
							filePath
						}

					end
					byt=gg['prompt']( {
						'选择文件: '
					}, infoCgf, {
						'file'
					}
					)
					if byt then
						fileContent=file.read(byt[1])
						fileName=string.match(byt[1], ".+/([^/]+)$")
						gg['saveVariable'](byt, cfgPath)
						if #directory['data']['objects']>0 then

							for i=0, #directory['data']['objects'] do

								if directory['data']['objects'][i]['name']==fileName then
									id=directory['data']['objects'][i]['id']
								end

							end

						end
						OrdinaryUpload('/云外链/', fileContent, fileName, policyid, id)
					end

					elseif owner[C1]=='返回程序\n'..logo then

					return AfterLogging(User, Pass)
					elseif owner[C1]=='删除文件' then

					local t={

					}

					for i=0, #directory['data']['objects'] do
						t[#t+1]=owner[i+4]
					end
					multiChoice=gg['multiChoice'](t)
					if multiChoice then

						for i=1, #directory['data']['objects']+1 do

							if multiChoice[i] then
								Cloud.DeleteFile(directory['data']['objects'][i-1]['id'])
							end

						end

					end

					else

					local C2=gg['choice']( {
						'复制直链', '修改名称', '删除文件'
					}, nil , '当前文件：'..directory['data']['objects'][C1-4]['name'])
					if C2 then

						if C2==1 then

							local interlinkage=urldecode(Cloud.StraightChain(directory['data']['objects'][C1-4]['id']))
							gg['copyText'](interlinkage)
							gg['alert']('复制成功\n'..interlinkage)
							elseif C2==2 then

							local project=gg['prompt']( {
								'名称(修改后直链会变)'
							}, {
								directory['data']['objects'][C1-4]['name']
							}, {
								'text'
							}
							)
							if project then
								Cloud.FileRenaming(directory['data']['objects'][C1-4]['id'], project[1])
							end

							elseif C2==3 then

:: renovate ::

							local Security=Cloud.Security(4)
							local Code=gg['prompt']( {
								'请输入安全码: '..Security
							}, {
								''
							}, {
								'text'
							}
							)
							if Code then

								if Code[1]==Security then
									Cloud.DeleteFile(directory['data']['objects'][C1-4]['id'])
									else
									gg['alert']('安全码输入错误！')
									goto renovate
								end

							end

						end

					end

				end
				OutsideCloudChain()
			end
			gg['setVisible']( false )
		end

	end

end
CloudUpdate=function (User, Pass)
:: check ::
	filePath=gg['getFile']()
	cfgPath=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/RLupload.cfg'
	cfgFile, infoCgf=loadfile(cfgPath), nil
	if cfgFile then
		infoCgf=cfgFile()
		cfgFile= nil
	end

	if not infoCgf then
		infoCgf={
			filePath
		}

	end
	directory=Cloud.getDirectory('云更新')
	if directory['msg']=='Path not exist' then
		Cloud.CreateFolder('/', '云更新/')
		goto check
	end

:: Sub ::
	SubMenu={

	}
	SubMenu[#SubMenu+1]=logo..'\n新建应用'
	SubMenu[#SubMenu+1]='搜索应用'
	if directory['data']['objects'][0] then
		SubMenu[#SubMenu+1]='删除应用'
	end
	SubMenu[#SubMenu+1]='返回程序\n'..logo
	if _s then

		for i=1, #_s do
			SubMenu[#SubMenu+1]=_s[i]
		end

		else

		if directory['data']['objects'][0] then

			for i=0, #directory['data']['objects'] do
				SubMenu[#SubMenu+1]=directory['data']['objects'][i]['name']
			end

		end

	end

	while true do

		if gg['isVisible']( true ) then

:: Sub2 ::
			local appCount = #SubMenu - 4
			local C1=gg['choice'](SubMenu, nil , '・用户账号：'..nickname..'\n・用户昵称：'..user_name..'\n・应用数量：'..appCount)
			if C1 then

				if SubMenu[C1]==logo..'\n新建应用' then
					local lvl, maxCnt = getUserLimit()
					if appCount >= maxCnt then
						gg.alert('・当前等级：'..lvl..'\n・最多可新建：'..maxCnt..' 个应用\n如需更多请升级权限等级！')
						return
					end
					P1=gg['prompt']( {
						'项目名称'
					}, nil , {
						'text'
					}
					)
					if P1 then
						Cloud.CreateFile('/云更新/'..P1[1], 'Update.ini')
						Cloud.CreateFile('/云更新/'..P1[1], 'Url.ini')
						Cloud.CreateFile('/云更新/'..P1[1], 'Script.lua')
					end

					elseif SubMenu[C1]=='返回程序\n'..logo then
					_s= nil
					return AfterLogging(User, Pass)
					elseif SubMenu[C1]=='搜索应用' then
					SubMenu2={
						['count']={
						}
					}

					for i=5, #SubMenu do
						SubMenu2[#SubMenu2+1]=SubMenu[i]
						SubMenu2['count'][#SubMenu2['count']+1]=i
					end
					SS=gg['prompt']( {
						'请输入关键词'
					}, nil , {
						'text'
					}
					)
					if SS then
						_s, _ss={
						}, {
						}
						for i=1, #SubMenu2 do
							if string['find'](SubMenu2[i], SS[1]) then
								table.insert(_s, SubMenu2[i])
								table.insert(_ss, SubMenu2['count'][i])
							end
						end
						if #_s<1 then
							gg['alert']('没有名为'..SS[1]..'的应用')
							goto Sub2
						end
						SubMenu= nil
						goto Sub
					end
					elseif SubMenu[C1]=='删除应用' then
					local __={
					}
					for i=0, #directory['data']['objects'] do
						__[i+1]=directory['data']['objects'][i]['name']
					end
					multiChoice=gg['multiChoice'](__)
					if multiChoice then
						for i=1, #directory['data']['objects']+1 do
							if multiChoice[i] then
								Cloud.DeleteFolder(directory['data']['objects'][i-1]['id'])
							end
						end
					end
					else
					if _s then
						fileName=directory['data']['objects'][_ss[C1-4]-5]['name']
						fileid=directory['data']['objects'][_ss[C1-4]-5]['id']
						else
						fileName=directory['data']['objects'][C1-5]['name']
						fileid=directory['data']['objects'][C1-5]['id']
					end
					policyid=directory['data']['policy']['id']
			
					local C2=gg['choice']( {
						'上传更新', '内置代码', '前置函数','删除应用'
					}, nil , fileName)
					
					if C2==1 then
						byt=gg['prompt']( {
							'选择文件: '
						}, infoCgf, {
							'file'
						}
						)
						if byt then
							time = os.clock()
							gg.saveVariable(byt, cfgPath)
							
							local f = io.open(byt[1], "rb")
							if not f then
								gg['alert']('错误：无法读取文件')
							else
								local fileContent = f:read("*a")
								f:close()
								
								local tips = ""
							
								if Cloud._tips_content and #Cloud._tips_content > 0 then
									tips = Cloud._tips_content .. '\n\n'
								end
								
								local finalContent = tips .. fileContent
								-- =================================
								
								local PN = gg.alert("是否选择文件加密\n如果你的脚本已经加密，那么不要选择加密，否则可能会报错", "加密", "不加密")
								
								local data
								if PN == 1 then
									data = encrypt(finalContent)
								else
									data = finalContent
								end

								UploadFile('/云更新/'..fileName,
								data,
								file.prefix(byt[1]),
								policyid,
								fileName)
							end
						end

							elseif C2==2 then
						local subdirectory = Cloud.getDirectory('云更新/'..fileName)

						if not subdirectory or not subdirectory['data'] or not subdirectory['data']['objects'] then
							gg['alert']('错误：无法获取云端目录内容')
						else
							local ID = nil
							for i = 0, #subdirectory['data']['objects'] do
								if subdirectory['data']['objects'][i]['name'] == 'Url.ini' then
									ID = subdirectory['data']['objects'][i]['id']
									break
								end
							end

							if not ID then
								gg['alert']('错误：未找到 Url.ini 文件')
							else
								local C = Cloud.StraightChain(ID, fileName)
								if not C then
									gg['alert']('错误：无法处理文件')
								else
									local decodedContent = urldecode(C)

									local embeddedFileName = fileName .. '内置外链.lua'
									Cloud.write(embeddedFileName, 'w+', 'loadYunLua("'..decodedContent..'")\n')

									local file = io.open(embeddedFileName)
									if not file then
										gg.alert('文件创建失败')
									else
										local data = file:read('*a')
										file:close()

										local function baseenc(data)
											local func, err = load(data)
											if not func then
												gg.alert('代码加载失败：' .. (err or ''))
												return ''
											end
											local bytecode = string.dump(func, true, true)
											local hexStr = ''
											for i = 1, #bytecode do
												hexStr = hexStr .. string.format('%02X', bytecode:byte(i))
											end
											return hexStr
										end

										data = "httpH" .. baseenc(data)
										local builtinContent = "--欢迎使用落叶工具箱\n--感谢您对落叶科技的支持与信任\n--官方交流3群：228756288\nloadYunLuaGroup('"..data.."')"
										local builtinFileName = fileName:gsub('%.lua$', '')..'-[内置代码].lua'
										io.open(builtinFileName, 'w'):write(builtinContent):close()

										gg.alert('获取成功\n外链文件: '..embeddedFileName..'\n内置文件: '..builtinFileName)
									end
								end
							end
						end
						
						elseif C2==3 then
							-- ========== 前置函数设置 ==========
							local tips_prompt = gg['prompt']({
								'前置函数文件\n执行项目前执行的东西(rlgg可执行)\n可以是公告,防抓包等\n留空则清除前置函数',
								'删除前置函数'
							}, {''}, {'file', 'checkbox'})
							
							if tips_prompt then
								if tips_prompt[2] == true then
									-- 勾选删除
									Cloud._tips_content = nil
									gg['alert']('前置函数已清除')
								elseif tips_prompt[1] ~= '' then
									-- 选择了文件
									local tips_content, err = file.read(tips_prompt[1])
									if tips_content then
										Cloud._tips_content = tips_content
										gg['alert']('前置函数已设置\n下次上传更新时将自动注入')
									else
										gg['alert']('读取文件失败：' .. (err or '未知错误'))
									end
								else
									gg['alert']('未选择文件')
								end
							end
			
							elseif C2==4 then
							-- 删除应用
							Cloud.DeleteFolder(fileid)
							gg['alert']('应用已删除')
							appMenuRunning = false
						end
					
				end  -- else 进入应用管理

				goto check
			end
			gg['setVisible']( false )
		end

	end

end

		
							
Cloudallow=function ()
:: check ::
	directory=Cloud.getDirectory('云容器')
	if directory['msg']=='Path not exist' then
		Cloud.CreateFolder('/', '云容器/')
		goto check
	end
	SubMenu={

	}
	SubMenu[#SubMenu+1]=logo..'\n新建容器'
	if directory['data']['objects'][0] then
		SubMenu[#SubMenu+1]='删除容器'
	end
	SubMenu[#SubMenu+1]='返回程序\n'..logo
	if directory['data']['objects'][0] then

		for i=0, #directory['data']['objects'] do
			SubMenu[#SubMenu+1]=directory['data']['objects'][i]['name']
		end

	end

	while true do

		if gg['isVisible']( true ) then

			local cnt = 0
			for _ in pairs(directory.data.objects or {}) do cnt = cnt + 1 end

			local C1 = gg.choice(SubMenu, nil,
			'・用户账号：' .. nickname ..
			'\n・用户昵称：' .. user_name ..
			'\n・容器数量：' .. cnt)

			if C1 then

				if SubMenu[C1]==logo..'\n新建容器' then
					local lvl, maxCnt = getUserLimit()
					if cnt >= maxCnt then
						gg.alert('・当前等级：'..lvl..'\n・最多可新建：'..maxCnt..' 个容器\n・如需更多请升级权限等级！')
						return
					end
					P1=gg['prompt']( {
						'容器名称'
					}, nil , {
						'text'
					}
					)
					if P1 then
						Cloud.CreateFile('/云容器/'..P1[1], 'Update.ini')
						Cloud.CreateFile('/云容器/'..P1[1], 'Url.ini')
						Cloud.CreateFile('/云容器/'..P1[1], 'Script.lua')
					end

					elseif SubMenu[C1]=='返回程序\n'..logo then
					AfterLogging(User, Pass)
					elseif SubMenu[C1]=='删除容器' then
					local __={

					}

					for i=0, #directory['data']['objects'] do
						__[i+1]=directory['data']['objects'][i]['name']
					end
					multiChoice=gg['multiChoice'](__)
					if multiChoice then

						for i=1, #directory['data']['objects']+1 do

							if multiChoice[i] then
								Cloud.DeleteFolder(directory['data']['objects'][i-1]['id'])
							end

						end

					end

					else
					depositName=directory['data']['objects'][C1-4]['name']
					depositid=directory['data']['objects'][C1-4]['id']
:: check2 ::

					while true do

						if gg['isVisible']( true ) then

							local directory2=Cloud.getDirectory('云容器/'..depositName)
							if #directory2['data']['objects'][0] then

								for i=1, #directory2['data']['objects'] do

									if directory2['data']['objects'][i]['name']=='Url.ini' then
										ID=directory2['data']['objects'][i]['id']
									end

									for i=1, #directory2['data']['objects'] do

										if directory2['data']['objects'][i]['name']=='Script.lua' then
											ScriptID=directory2['data']['objects'][i]['id']
										end

									end

								end

							end

							local container1={

							}
							container1[#container1+1]=logo..'\n内置代码'
							container1[#container1+1]='设置项目'
							container1[#container1+1]='返回上页\n'..logo
							introduce=load(Cloud.GetFileContent(ID))()
							if introduce then

								for i=1, #introduce do
									container1[#container1+1]='\n功能名称: '..introduce[i][1]..'\n功能描述 :'..introduce[i][2]..'\n最后更新: '..introduce[i][3]..'\n'
								end

							end

							local C2=gg['choice'](container1, nil , depositName)
							if C2 then

								if container1[C2]==logo..'\n内置代码' then
									C=Cloud.StraightChain(ScriptID)
									gg['copyText'](urldecode(C))
									function url_decode(str)
										str = string.gsub(str, "+", " ")
										str = string.gsub(str, "%%(%x%x)", function(h)
											return string.char(tonumber(h, 16))
										end)
										return str
									end

									local encoded_url = C
									local decoded_url = url_decode(encoded_url)
									内置链接=decoded_url
									内置代码=EmCode(内置链接)
									file.write(depositName..'-容器内置代码.lua', '--[[\n\n内置代码\n'..内置代码..'\n\n原链接\n'..内置链接..'\n\n]]'..'\n\nloadYunLua(\''..内置代码..'\')')
									gg['alert']('已保存至同目录下的 "'..depositName..'-容器内置代码.lua"')
									
									
									elseif container1[C2]=='设置项目' then
									local directory3=Cloud.getDirectory('云更新')
									local projectN1, projectN2={

									}, {

									}

									if directory3['data']['objects'][0] then
										for i=0, #directory3['data']['objects'] do
											projectN1[#projectN1+1]=Cloud.getDirectory('云更新/'..directory3['data']['objects'][i]['name'])
										end
									end

									for i=1, #projectN1 do

										for k=0, #projectN1[i]['data']['objects'] do

											if projectN1[i]['data']['objects'][k]['name']=='Update.ini' then
												projectN2[i]=load(Cloud.Content(urldecode(Cloud.StraightChain(projectN1[i]['data']['objects'][k]['id'])))['content'])()
											end

										end

									end

									local containerN, containerD, containerU, containerid, True={

									}, {

									}, {

									}, {

									}, {

									}

									for i=1, #projectN2 do
										containerN[i]=projectN2[i]['name']
										containerD[i]=projectN2[i]['date']
										containerU[i]=projectN2[i]['url']
										containerid[i]=projectN2[i]['id']
										True[i]= true
									end
									multiChoice=gg['multiChoice'](containerN)
									if multiChoice then
										Containers, Containerss={

										}, {

										}

										for _, v in pairs(multiChoice) do
											Containers[#Containers+1]={
												containerN[_], 'nil', containerD[_], containerU[_], containerid[_]
											}
											Containerss[#Containerss+1]='功能名称: '..Containers[#Containers][1]..'\n功能描述 :'..Containers[#Containers][2]..'\n最后更新: '..Containers[#Containers][3]
										end
										Container=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/Container.cfg'
										gg['saveVariable'](Containers, Container)
										local readContainer=file.read(Container)
										local directory2=Cloud.getDirectory('云容器/'..depositName)
										if #directory2['data']['objects'][0] then

											for i=1, #directory2['data']['objects'] do

												if directory2['data']['objects'][i]['name']=='Url.ini' then
													ID=directory2['data']['objects'][i]['id']
												end

											end

											for i=1, #directory2['data']['objects'] do

												if directory2['data']['objects'][i]['name']=='Script.lua' then
													ScriptID=directory2['data']['objects'][i]['id']
												end

											end

										end
										Cloud.EditFile(ID, readContainer)
										ProjectEnd=[[url=load(gg.makeRequest(']]..urldecode(Cloud.StraightChain(ID))..[[').content)()

Containerid={}
Containerid[#Containerid+1]='▤管理菜单'
for i=1, #url do
Containerid[#Containerid+1]='功能名称: '..url[i][1]..'\n功能描述: '..url[i][2]..'\n最后更新: '..url[i][3]..'\n'
end

Containerid2={}
for _, v in pairs(Containerid) do
if Containerid[_]~='▤管理菜单' then
	Containerid2[#Containerid2+1]=Containerid[_]
end
end

for i=1, #Containerid2 do
Containerid2[i]=function()
	pcall(load(gg.makeRequest(url[i][4]).content))
end
end



--菜单寄存
deposit={Containerid}

primaryMenu=function(first)

while true do
	if gg['isVisible'](true) then
	
		::main::
	
		if #deposit == 1 then
			page=''
		else
			page='(第'..#deposit..'页)'
		end
	
		C1=gg['choice'](first, nil, '落叶工具箱\n共有'..#deposit[#deposit]-(1)..'个应用 '..page)
		if C1 then
			if Containerid[C1] == '▤管理菜单' then
				local search={}
				search[#search+1]='搜索应用'
				if #deposit > 1 then
					search[#search+1]='返回上一页'
				end
				search[#search+1]='退出脚本'
				::main2::
				C2=gg['choice'](search, nil, '▤管理菜单')
				if C2 then
					if search[C2] == '搜索应用' then
						P1=gg['prompt']({'请输入关键词'}, nil, {'text'})
						if P1 then
							_1, _2={}, {}
							--for _, v in pairs(first) do
							_1[#_1+1]='▤管理菜单'
							for i=2, #first do
								if string['find'](string['lower'](first[i]), string['lower'](P1[1])) then
									table.insert(_1, first[i])
								end
							end
							if #_1 < 2 then
								gg['alert']('没有关键词为 '..P1[1]..' 的应用哦~')
								goto main
							end
							deposit[#deposit+1]=_1
							menuControl=_1
							primaryMenu(_1)
						else
							goto main2
						end
					elseif search[C2] == '返回上一页' then
						if #deposit == 1 then
							gg['alert']('已是初始页~')
							goto main
						end
						--删除菜单table元素
						deposit[#deposit]=nil
						menuControl=deposit[#deposit]
						primaryMenu(deposit[#deposit])
					elseif search[C2] == '退出脚本' then
						os.exit()
					end
				else
					goto main
				end
			else
				for i=1, #Containerid do
					if deposit[#deposit][C1]==Containerid[i] then
						fun=i-1
					end
				end
				Containerid2[fun]()
				goto main
			end
		end
		gg['setVisible'](false)
	end
end
end

menuControl=Containerid

primaryMenu(menuControl)]]
										Cloud.write(gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/interlinkage.cfg', 'w+', ProjectEnd)
										time=os.clock()
										Cloud.EditFile(ScriptID, encrypt(gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/interlinkage.cfg'))
									end

									elseif container1[C2]=='移除项目' then

									elseif container1[C2]=='返回上页\n'..logo then

									goto check
									else
									P1=gg['prompt']( {
										'功能名称', '功能描述', '最后更新'
									}, {
										introduce[C2-3][1], introduce[C2-3][2], introduce[C2-3][3]
									}, {
										'text', 'text', 'text'
									}
									)
									if P1 then
										introduce[C2-3]={
											P1[1], P1[2], P1[3], introduce[C2-3][4], introduce[C2-3][5]
										}
										Container=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/Container.cfg'
										gg['saveVariable'](introduce, Container)
										local readContainer=file.read(Container)
										Cloud.EditFile(ID, readContainer)
									end

								end

								else
								gg['setVisible']( false )
							end

							goto check2
						end

					end

				end

				goto check
			end
			gg['setVisible']( false )
		end

	end

end



AfterLogging=function (User, Pass)
:: check ::
	_Admin, Cookie=AccountLogin(User, Pass)
	user_name=_Admin['data']['user_name']
	nickname=_Admin['data']['nickname']
	getMemory=Cloud.getMemory()
	Used = tonumber(getMemory['data']['used']) or 0
	remain = tonumber(getMemory['data']['free']) or 0
	total = tonumber(getMemory['data']['total']) or 0
	kk=kg
	if kk:match('Cloudreve(.-)Cloudreve') ~= 'k' then
		while true do end end
	while true do
		local user_type
		if total > 250 * 1024 * 1024 then
			user_type = "尊享会员"
			elseif total > 50 * 1024 * 1024 then
			user_type = "荣耀会员"
			elseif total > 15 * 1024 * 1024 then
			user_type = "内测用户"
			else
			user_type = "普通用户"
		end
		
		local START_STR = "2024年08月21日12时00分00秒"

		local year, month, day, hour, min, sec = START_STR:match("(%d+)年(%d+)月(%d+)日(%d+)时(%d+)分(%d+)秒")
		if not (year and month and day and hour and min and sec) then
			gg.alert("起始时间格式写错了！")
			os.exit()
		end

		local start_ts = os.time({
			year = tonumber(year),
			month = tonumber(month),
			day = tonumber(day),
			hour = tonumber(hour),
			min = tonumber(min),
			sec = tonumber(sec)
		})

		local now_ts = os.time()

		local diff = now_ts - start_ts
		local days = math.floor(diff / 86400)
		local hours = math.floor((diff % 86400) / 3600)
		local mins = math.floor((diff % 3600) / 60)
		local secs = diff % 60

		local noticeContent = string.format("・本工具已稳定运行：%d天%d小时%d分%d秒", days, hours, mins, secs)
		local yn = gg.makeRequest("http://wl.luoyeyun.icu/api/steve/index.php?type=24hours").content
		local js = table.json(yn)
		local unique_visits_24h = js.unique_visits_24h
		if gg['isVisible']( true ) then
			ltstxt=''
			local login={
			}
			login[#login+1]='官方公告'
			login[#login+1]='使用教程'
			login[#login+1]='公告聊天室'
			login[#login+1]='落叶云验证'
			login[#login+1]='落叶云更新'
			login[#login+1]='落叶云容器'
			login[#login+1]='落叶云网盘'
			login[#login+1]='落叶云外链'
			login[#login+1]='落叶云加密'
			login[#login+1]='落叶脚本验证'
			login[#login+1]='升级权限'
			login[#login+1]='激活权限'
			login[#login+1]='切换账号'
			login[#login+1]='返回上页'
			local Tips='・落叶用户交流3群：228756288\n'
			local ls = '集百家之长，铸最强工具！'
			local ms = noticeContent..'\n'..logo
			local C1=gg['choice'](login, nil , "・当前昵称：" ..nickname..'\n・当前账号：'..user_name..'\n・权限等级：'..user_type..'\n・今日访问人数：'..unique_visits_24h..'\n・用户容量：已用：'..Used..'字节(bites)・剩余：'..remain..'字节(bites)・共有：'..total..'字节(bites) \n'..logo..'\n'..Tips..'\n'..ms..'\n'..ls)
			if C1 then
				if login[C1]=='落叶云更新' then
					HY()
					CloudUpdate(User, Pass)
					elseif login[C1]=='落叶云容器' then
					HY()
					Cloudallow()
					elseif login[C1]=='落叶云网盘' then
					HY()
					OutsideCloudChain()
					elseif login[C1]=='落叶云验证' then
					HY()
					Cloud_Verification()
					elseif login[C1]=='激活权限' then
					Activate()
					elseif login[C1]=='升级权限' then
					HYhh()
					elseif login[C1]=='公告聊天室' then
					Cloud.Chat(nickname)
					elseif login[C1]=='落叶云外链' then
					HY()
					loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW4ubHVveWVrai50b3AvZi85VkYyLyVFNyVCRCU5MSVFNyU5QiU5OCVFNCVCOCU4QSVFNCVCQyVBMC5sdWElNUIlRTUlOEElQTAlRTUlQUYlODYlRTUlQUUlOEMlRTYlODglOTAlNUQubHVhIik")
					elseif login[C1]=='官方公告' then
					local api = "https://www.luoyekj.top/view.php?slug=doc-20260224203840&raw=1"
					local yn = gg.makeRequest(api).content
					gg.alert("官方最新公告\n"..yn)
					elseif login[C1]=='落叶加密' then
					HY()
					loadYunLua("http://wl.luoyeyun.icu/down.php/2954381c217276c1b99bfc37dcf2a4ff.lua")
					elseif login[C1]=='切换账号' then
					infoCgf['login']= nil
					gg['saveVariable'](infoCgf, cfgPath)
					NetworkDiskLogin()
					elseif login[C1]=='返回上页' then
					primaryMenu(menuControl)
					elseif login[C1]=='落叶脚本验证' then
					HY()
					loadYunLua("https://69.luoyekj.top/down.php/d2617ac7203544072b58430c8f3287bd.lua")
					elseif login[C1]=='使用教程' then
					local Url1='https://share.weiyun.com/gLZGVBjm'
					alert=gg['alert2']('教程地址', Url1, '打开', '复制')
					if alert then
						if alert==1 then
							gg.goURL(Url1)
							elseif alert==2 then
							gg['copyText'](Url1)
							gg['alert']('复制成功')
						end
					end
				end
				goto check
			end
			gg['setVisible']( false )
		end
	end
end

NetworkDiskLogin=function ()
	local url = "https://cn.apihz.cn/api/ip/chaapi.php?id=10002325&key=luoyekeji2025666&ip=" --.. target_ip
	local response = gg.makeRequest(url)
	if not response or response.code ~= 200 then
		gg.alert("请求失败，请检查网络连接或URL")
		return
	end

	local data = table.json(response.content)
	local msg = data.msg
	local ip = data.ip
	local yp = string.format("：%s的朋友！", msg)
	while true do
		if gg['isVisible']( true ) then
:: renovate ::
			cfgPath=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/Clouereve.cfg'
			cfgFile=loadfile(cfgPath)
			if cfgFile then
				infoCgf=cfgFile()

				else
				gg['saveVariable']( {
					['Url']={
						Url
					}

				}, cfgPath)
				goto renovate
			end

			local lastTs = infoCgf.lastLogin or 0
			local nowTs = os.time()
			local diff = nowTs - lastTs
			local day = math.floor(diff / 86400)
			local hour = math.floor(diff % 86400 / 3600)
			local min = math.floor(diff % 3600 / 60)
			local tip = ""
			if diff <= 0 then
				tip = "本次为首次登录"
				else
				tip = string.format("您已距离上次登录： %d天%d小时%d分钟\n欢迎回来！", day, hour, min)
			end
			infoCgf.lastLogin = nowTs
			gg.saveVariable(infoCgf, cfgPath)

			if infoCgf.login then
				gg.alert("自动登录成功\n" .. tip)
				AfterLogging(infoCgf.login[1], infoCgf.login[2])
			end
			owner={

			}
			owner[#owner+1]='联系客服'
			owner[#owner+1]='内置教程'
			owner[#owner+1]='注册账号'
			owner[#owner+1]='添加账号'
			if #infoCgf~=0 then
				owner[#owner+1]='删除账号'
			end
			owner[#owner+1]='返回程序\n'..logo
			for i=1, #infoCgf do
				owner[#owner+1]=infoCgf[i][3]..'\n'..infoCgf[i][1]
			end
			if kg:match('Cloudreve(.-)Cloudreve') ~= 'k' then
				while true do end
			end
			local c1=gg['choice'](owner, nil , '落叶网盘・捐助版\n官网链接: https://www.luoyewp.icu\n・注册状态：开启\n・网络状态：'.. wefi ..'\n・欢迎你，来自'..yp..'\n'..logo..'\n・实时公告：'.. Gk .. '\n'..logo)
			if c1 then

				if owner[c1]=='联系客服' then
					qq.join(2701747392)
					elseif owner[c1]=='内置教程' then

					alert=gg['alert2']('教程地址', Url, '打开', '复制')
					if alert then

						if alert==1 then
							gg.goURL(Url)
							elseif alert==2 then
							gg['copyText'](Url)
							gg['alert']('复制成功')
						end

					end

					elseif owner[c1]=='注册账号' then
					local c2=gg['choice']( {
						'接口注册', '网页注册',
					}, nil , '落叶网盘工具\n免费注册\n'..logo)
					if c2 then

						if c2==2 then
							gg.goURL(Url..'/signup')
							elseif c2==1 then
							Cloud.Registered_account()
						end

					end

					elseif owner[c1]=='添加账号' then
:: start2 ::
   
    local result = regui_login()
    
    if result and result[1] ~= 'false' then
        local account = {result.mail, result.pass}
        z1, m1 = account[1], account[2]
        
        for i=1, #account do
            if account[i]=='' then
                return gg['alert']('参数有误')
            end
        end

        local info, Cookie = AccountLogin(account[1], account[2])
        local msg = info['msg']
        if _Admin['code']~=0 then
            loadingBox['关闭']()
            gg['alert2']('登录失败', '凭证无效 '..msg)
            goto start2
        end

        local nickname = _Admin['data']['nickname']
        infoCgf[#infoCgf+1] = {
            account[1], account[2], nickname
        }
        gg['saveVariable'](infoCgf, cfgPath)
        z1, m1 = nil, nil
    end




					elseif owner[c1]=='返回程序\n'..logo then
					primaryMenu(menuControl)
					elseif owner[c1]=='删除账号' then

					local t={

					}

					for i=1, #infoCgf do
						t[#t+1]=infoCgf[i][1]
					end
					multiChoice=gg['multiChoice'](t)
					if multiChoice then

						local count={

						}

						for i, v in pairs(multiChoice) do
							count[#count+1]=i
						end

						for k=#count, 1, -1 do
							table.remove(infoCgf, count[k])
						end
						gg['saveVariable'](infoCgf, cfgPath)
					end

					else

					local info, Cookie=AccountLogin(infoCgf[c1-6][1], infoCgf[c1-6][2])
					local nickname=_Admin['data']['nickname']
					local alert=gg['alert2']('落叶工具箱','当前昵称：'..nickname.. '\n当前账号：'..infoCgf[c1-6][1], '登录系统', '重置昵称')
					if alert then

						if alert==2 then

							local project=gg['prompt']( {
								'请输入您要的重置名称:'
							}, {
								Res_name or nickname
							}, {
								'text'
							}
							)
							if project then
								Cloud.EditNickname(project[1])
								infoCgf[c1-6]={
									infoCgf[c1-6][1], infoCgf[c1-6][2], project[1]
								}
								gg['saveVariable'](infoCgf, cfgPath)
							end

							elseif alert==1 then
							infoCgf['login']={
								infoCgf[c1-6][1], infoCgf[c1-6][2]
							}
							gg['saveVariable'](infoCgf, cfgPath)
							AfterLogging(infoCgf[c1-6][1], infoCgf[c1-6][2])
						end

					end

				end

				goto renovate
			end
			gg['setVisible']( false )
		end

	end

end

Activate = function()
	Clipboard = gg.getClipboard()
	if #Clipboard ~= 36 then
		Clipboard = ''
	end
	P9 = gg['prompt']({'请输入激活码'}, {Clipboard}, {'text'})
	if P9 then
		ac = activate(P9[1])
		if ac['code'] == '0' then
			gg['alert']('使用兑换码激活成功\n若会员未到账请退出账号重新登录')
			else
			gg['alert2']('落叶工具箱', '\n')
			gg.htmlAlert(nil, '<h3>落叶工具箱</h3><p>兑换码激活失败</p><a href=""兑换码无效或已被使用</a>')
		end
	end
end



HYhh = function ()
	local functionTable = {
		lb1,
		lb2,
		AfterLogging,
	}
	local options = {
		"会员权益",
		"会员升级",
		"返回上页",
	}
	local description = "限时活动，永久尊享会员仅售8元，时间有限，点击下方会员升级即可抢购！！"

	local EMTool = gg.choice(options, nil, description)

	if EMTool then
		functionTable[EMTool]()
	end
end

lb1 = function ()
	local GB = gg.makeRequest("http://shuixian.ltd/main/backend/document/Passage.php?wfxbgbgxwxmazwg").content
	gg.alert(GB)
end


lb2 = function()
	local lvl, maxCnt = getUserLimit()
	local nextLevel, price, desc
	if lvl == "普通用户" then
		nextLevel = "荣耀会员"
		price = "5元首月"
		desc = "落叶工具箱永久会员，新人首月只要 5 块钱！"
		elseif lvl == "荣耀会员" then
		nextLevel = "尊享会员"
		price = "8元首周"
		desc = "尊享会员首周特价 8 元，过时恢复原价！"
		elseif lvl == "内测用户" then
		nextLevel = "荣誉会员"
		price = "5元首周"
		desc = "荣誉会员首月特价 5 元，过时恢复原价！"
		elseif lvl == "荣誉会员" then
		nextLevel = "至尊会员"
		price = "8元首周"
		desc = "尊享会员首周特价 8 元，过时恢复原价！"
		else
		gg.alert("您的当前权限等级 为："..lvl.."\n已是目前最高等级，无需升级！")
		return
	end

	local options = {
		("商品：%s\n价格：%s\n说明：%s"):format(nextLevel, price, desc),
		"返回上页"
	}
	local choice = gg.choice(options, nil,
	"当前权限："..lvl.."\n请选择要升级的套餐：")

	if choice == 1 then
		if nextLevel == "荣耀会员" then lb11() end
		if nextLevel == "尊享会员" then lb22() end
	end
end

lb11 = function ()
	app.openUrl("https://shop.xiaoman.top/liebiao/3DEAFC1DC1F732CA")
end

lb22 = function ()
	app.openUrl("https://shop.xiaoman.top/liebiao/3DEAFC1DC1F732CA")
end

Cloud_Verification=function ()
	Cloud2={

	}
	Cloud2.write=function (path, method, data)
		file_sky=io['open'](path, method)
		if (file_sky) then
			file_sky:write(data)
			io['close'](file_sky)
		end

	end
	Cloud2.read=function (path)
		local tmp;
		file_sky=io['open'](path, 'r+')
		if (file_sky) then
			tmp=file_sky:read()
			tmp=tostring(tmp)
			io['close'](file_sky)
		end

		return tmp
	end
	ToKey=function (t)
		local tmp={

		}

		for i, v in pairs(t) do
			tmp[v]=i
		end

		return tmp
	end

	function decode_unicode(str)
		local decoded_str=""
		local i=1
		while i<=#str do

			local char=string.sub(str, i, i)
			if char=="\\" and i<#str then

				local next_char=string.sub(str, i+1, i+1)
				if next_char=="u" then

					local hex=string.sub(str, i+2, i+5)
					local code=tonumber(hex, 16)
					decoded_str=decoded_str..utf8.char(code)
					i=i+6
					else
					decoded_str=decoded_str..char
					i=i+1
				end

				else
				decoded_str=decoded_str..char
				i=i+1
			end

		end

		return decoded_str
	end
	AnalyticCipher=function (encode)
		local
		function decodeHtmlEntities(str)
			local htmlEntities={
				['quot']='"', ['amp']='&', ['apos']="'", ['lt']='<', ['gt']='>', ['nbsp']=' ', ['ndash']='-', ['mdash']='-', ['hellip']='...', ['lsquo']="'", ['rsquo']="'", ['sbquo']=",", ['ldquo']='"', ['rdquo']='"', ['bdquo']=',', ['dagger']='+', ['Dagger']='+', ['permil']='%', ['lsaquo']='<', ['rsaquo']='>', ['euro']='€', ['ensp']=' ', ['emsp']=' ', ['thinsp']=' ', ['zwnj']='', ['zwj']='', ['lrm']='', ['rlm']='', ['micro']='µ', ['amp']='&', ['#10']='\n',
			}

			return str:gsub('&(.-);', htmlEntities)
		end

		local
		function decodeUnicode(code)
			return string.char(tonumber(code, 16))
		end

		local decode=encode:gsub('\\u(%x%x%x%x)', decodeUnicode)
		decode=decodeHtmlEntities(decode)
		local start, _, textareaContent=decode:find('<textarea.-\n*>(.-)</textarea')
		local Path=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'卡密.txt'
		Cloud2.write(Path, 'w', textareaContent)
		tmp={

		}
		kami=io.open(Path, 'r')
		while true do
			km=kami:read()
			if not km then

				break

			end
			table.insert(tmp, km)
		end
		table.concat(tmp)
		return tmp
	end
	Cloud2.Security=function (Security)
		local ck={
			'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'
		}

		local mark=''
		for i=1, Security do
			uuid=math['random'](1, #ck)
			mark=mark..ck[uuid]
		end

		return mark
	end
	Url2='https:/www.luoyeyun.icu'
	local logo='----------------------'
	getVerification=function ()
		local URL=Url2..'/user/code.php?r='..getAbsTime()
		Get=gg['makeRequest'](URL)
		_Cookie=Get['headers']['Set-Cookie'][1]
		_Content=Get['content']
		return _Cookie, _Content
	end
	Login_interface=function (user, pass, code, Cookie)
		if user then

			if not code then
				code=''
			end
			Get=getHttpsRequest(Url2..'/user/login.php?act=login', {
				['Cookie']=Cookie
			}, [[pass=]]..pass..[[&code=]]..tostring(code)..[[&user=]]..user..[[]])
			if Get['headers']['Set-Cookie'] then
				_Cookie=Get['headers']['Set-Cookie'][1]
			end
			_Content=Get['content']
		end

		return _Cookie, table['json'](_Content)
	end
	ReceiveCard=function ()
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=qiandao', {
			['Cookie']=Cookie
		}
		)
		return table['json'](Get['content'])['msg']
	end
	member=function (power)
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=uppower', {
			['Cookie']=Cookie
		}, 'power='..power)
		return table['json'](Get['content'])['msg']
	end
	property=function ()
		Get=getHttpsRequest(Url2..'/user/uppower.php', {
			['Cookie']=Cookie
		}
		)['content']
		data={

		}
		data.nonCash=Get:match('剩余不可提现余额：(.-)</span>')
		data.CardLimit=Get:match('剩余卡密额度：(.-)</span>')
		data.AgencyQuota=Get:match('剩余代理额度：(.-)</span>')
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=upcheck_money', {
			['Cookie']=Cookie
		}, 'power=0')['content']
		data.Authority=decode_unicode(table.json(Get)['need'])
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=upcheck_date', {
			['Cookie']=Cookie
		}, 'power=0')['content']
		data.date=decode_unicode(table.json(Get)['msg'])
		return data
	end
	addApplication=function (name, v, img)
		if not img then
			img='assets/img/Program/default.png'
		end
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=addapp', {
			['Cookie']=Cookie
		}, [[name=]]..name..[[&img=]]..img..[[&version=]]..v..[[]])
		return table['json'](Get['content'])['msg']
	end
	DeleteApp=function (id)
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=appdel&id='..id, {
			['Cookie']=Cookie
		}
		)
		return table['json'](Get['content'])['msg']
	end
	Application_info=function ()
		Get=gg['makeRequest'](Url2..'/user/ajax2.php?act=get_apps', {
			['Cookie']=Cookie
		}, nil , 'GET')
		return table['json'](Get['content'])
	end
	AppEdit=function (name, appgg, v, info, active, id, img)
		if not img then
			img='assets/img/Program/default.png'
		end

		if active== true then
			active='y'
			else
			active='n'
		end
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=appedit&id='..id, {
			['Cookie']=Cookie
		}, [[name=]]..name..[[&img=]]..img..[[&appgg=]]..appgg..[[&version=]]..v..[[&version_info=]]..info..[[&active=]]..active..[[]])
		return table['json'](Get['content'])['msg']
	end
	Transmission=function (mi, rc4, id)
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=editApp_safe&id='..id, {
			['Cookie']=Cookie
		}, [[mi_state=y&mi_type=3&mi_sign=y&mi_sign_in=y&print_sign=n&mi_time=]]..mi..[[&rc4_key=]]..rc4..[[]])
		return table['json'](Get['content'])['msg']
	end
	example=function (id)
		Get=getHttpsRequest(Url2..'/user/automaticsample.php?appid='..id..'&type=rlgg', {
			['Cookie']=Cookie
		}, nil , 'GET')
		return Get['content']
	end
	CreateCard=function (add, zdy, length, num, note, time, id)
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=addappkm', {
			['Cookie']=Cookie
		}, [[type=code&add_amount=]]..add..[[&proid=]]..id..[[&km_zdy=]]..zdy..[[&kmstructure=1&km_time=]]..time..[[&km_length=]]..length..[[&km_num=]]..num..[[&note=]]..note..[[]])
	end
	getKami=function (id, use)
		if id then

			if not use then
				use=0
			end
			URL1=Url2..'/user/ajax.php?act=appkmlist_table&appid='..id..'&use='..use..'&type=2&method=1&page=1&limit=9999'
			else
			URL1=Url2..'/user/ajax.php?act=appkmlist_table&type=2&method=1&page=1&limit=9999'
		end
		Get=getHttpsRequest(URL1, {
			['Cookie']=Cookie
		}, nil , 'GET')
		return table.json(Get['content'])
	end
	ImportCard=function (amount, note, kmlist, time, id)
		Get=getHttpsRequest(Url2..'/user/ajax2.php?act=import_km', {
			['Cookie']=Cookie
		}, [[amount=]]..amount..[[&note=]]..note..[[&import_type=0&kmlist=]]..kmlist..[[&km_time=]]..time..[[&appid=]]..id..[[]])
		return table['json'](Get['content'])['msg']
	end
	DeleteCard=function (id)
		Get=getHttpsRequest(Url2..'/user/ajax.php?act=appkm_del&id='..id, {
			['Cookie']=Cookie
		}, nil , 'GET')
		return table['json'](Get['content'])['msg']
	end

:: renovate ::
	cfgPath=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/落叶云验证.cfg'
	cfgFile=loadfile(cfgPath)
	if cfgFile then
		infoCgf=cfgFile()
		else
		gg['saveVariable']( {

		}, cfgPath)
		goto renovate
	end
	editingApp=function ()
		local lx={
			'hour', 'day', 'week', 'month', 'season', 'year', 'longuse'
		}

		local lx2={
			'小时卡', '天卡', '周卡', '月卡', '季卡', '年卡', '永久卡'
		}
		menu4={

		}
		menu4[#menu4+1]='应用编辑'
		menu4[#menu4+1]='传输安全'
		menu4[#menu4+1]='导入卡密'
		menu4[#menu4+1]='编辑卡密'
		menu4[#menu4+1]='下载示例'
		menu4[#menu4+1]='RC4d秘钥'
		menu4[#menu4+1]='返回上页'
:: renovate5 ::
		App=Application_info()
		while true do

			if gg['isVisible']( true ) then
				C5e=gg['choice'](menu4, nil , menu3[C4d])
				if C5e then

					if menu4[C5e]=='返回上页' then
						appManagement()
						elseif menu4[C5e]=='编辑卡密' then

:: KAMI ::
						getKaMi={
							['Kami']=getKami(App['data'][C4d-4]['id']), ['km']={

							}, ['name']={

							}, ['note']={

							}, ['id']={

							}, ['km_time']={

							}, ['km_use']={

							}

						}

						while true do

							if gg['isVisible']( true ) then

								for _, v in pairs(getKaMi['Kami']['data']) do
									getKaMi['km'][_+1]=getKaMi['Kami']['data'][_]['kami']
									getKaMi['note'][_+1]=getKaMi['Kami']['data'][_]['note']
									getKaMi['id'][_+1]=getKaMi['Kami']['data'][_]['id']
									getKaMi['km_time'][_+1]=getKaMi['Kami']['data'][_]['km_time']
									getKaMi['km_use'][_+1]=getKaMi['Kami']['data'][_]['km_use']
								end
								searchChoice={

								}
								searchChoice[#searchChoice+1]=logo..'\n搜索卡密'
								searchChoice[#searchChoice+1]='添加卡密'
								if #getKaMi['km']>0 then
									searchChoice[#searchChoice+1]='删除卡密'
								end
								searchChoice[#searchChoice+1]='返回上页\n'..logo
								if #getKaMi['km']>0 then

									for i=1, #getKaMi['km'] do

										for v=1, #lx do

											if getKaMi['km_time'][i]==lx[v] then
												getKaMi['km_time'][i]=lx2[v]
											end

										end

										if getKaMi['km_use'][i]=='n' then
											getKaMi['km_use'][i]='未使用'
											else
											getKaMi['km_use'][i]='已使用'
										end
										searchChoice[#searchChoice+1]='\n卡密: '..getKaMi['km'][i]..'\n类型: '..getKaMi['km_time'][i]..'\n状态: '..getKaMi['km_use'][i]..'\n'
									end

								end
								C7g=gg['choice'](searchChoice, nil , '卡密列表'..'\n卡密数: '..getKaMi['Kami']['count'])
								if C7g then

									if searchChoice[C7g]=='返回上页\n'..logo then

										goto renovate5
										elseif searchChoice[C7g]=='删除卡密' then

										local multi={

										}

										for i=1, #getKaMi['km'] do
											multi[#multi+1]=searchChoice[4+i]
										end
										multiChoice=gg['multiChoice'](multi, nil , '删除卡密')
										if multiChoice then

											for i=1, #getKaMi['km'] do

												if multiChoice[i] then
													DeleteCard(getKaMi['id'][i])
												end

											end
											gg['alert2']('删除卡密', '删除成功！')
											goto KAMI
										end

										elseif searchChoice[C7g]=='添加卡密' then

:: KAMI2 ::
										P7g=gg['prompt']( {
											'自定义卡密', '备注', '提示', '小时卡', '天卡', '周卡', '月卡', '季卡', '年卡', '永久卡'
										}, {
											[3]='以下选项仅可勾选一个否则按最靠前的类型提交'
										}, {
											'text', 'text', 'text', 'checkbox', 'checkbox', 'checkbox', 'checkbox', 'checkbox', 'checkbox', 'checkbox'
										}
										)
										if P7g then

											if P7g[1]=='' then
												gg['alert']('请输入卡密')
												goto KAMI2
											end

											for i=4, 10 do

												if P7g[i] then
													gg['alert2']('自定义卡密', ImportCard(1, P7g[2], P7g[1], lx[i-3], App['data'][C4d-4]['id']))
													goto KAMI
													break

												end

											end

										end

										else
										gg['alert']('卡密操作暂未开发')
									end

									else
									gg['setVisible']( false )
								end

							end

						end

						elseif menu4[C5e]=='导入卡密' then
						filePath='/sdcard/'
						cfgPath2=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/云验证2.cfg'
						cfgFile2, infoCgf2=loadfile(cfgPath2), nil
						if cfgFile2 then
							infoCgf2=cfgFile2()
							cfgFile2= nil
						end

						if not infoCgf2 then
							infoCgf2={
								filePath
							}

						end
						P5e=gg['prompt']( {
							'选择卡密文件\n一行一个卡密，\\n换行'
						}, {
							infoCgf2[1]
						}, {
							'file'
						}
						)
						if P5e then
							gg['saveVariable']( {
								P5e[1]
							}, cfgPath2)
							P6f=gg['prompt']( {
								'提示', '小时卡', '天卡', '周卡', '月卡', '季卡', '年卡', '永久卡',
							}, {
								'选一种类型输入对应的数量即可', '', '', '', '', '', '', '',
							}, {
								'text', 'text', 'text', 'text', 'text', 'text', 'text', 'text'
							}
							)
							if P6f then

								for i=2, #P6f do

									if P6f[i]~='' then
										gg['alert2']('导入本地卡密', ImportCard(P6f[i], string.match(P5e[1], ".+/([^/]+)$"), file.read(P5e[1]), lx[i-1], App['data'][C4d-4]['id']))
									end

								end

							end

						end

						elseif menu4[C5e]=='添加卡密' then
						P4d=gg['prompt']( {
							'修改时长', '卡密前缀(可留空)', '卡密长度', '生成数量', '卡密备注(没有可不填)'
						}, {
							1, '', 10, 1, '',
						}, {
							'text', 'text', 'text', 'text', 'text'
						}
						)
						if P4d then
							C6f=gg['choice']( {
								'小时卡', '天卡', '周卡', '月卡', '季卡', '年卡', '永久卡'
							}, nil , '选择卡密类型')
							if C6f then
								CreateCard(P4d[1], P4d[2], P4d[3], P4d[4], P4d[5], lx[C6f], App['data'][C4d-4]['id'])
								gg['alert']('创建成功')
							end

						end

						elseif menu4[C5e]=='下载示例' then
						filePath='/sdcard/'
						cfgPath3=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/云验证3.cfg'
						cfgFile3, infoCgf3=loadfile(cfgPath3), nil
						if cfgFile3 then
							infoCgf3=cfgFile3()
							cfgFile3= nil
						end

						if not cfgFile3 then
							cfgFile3={
								filePath
							}

						end
						P3c=gg['prompt']( {
							'保存目录'
						}, {
							infoCgf3[1]
						}, {
							'path'
						}
						)
						if P3c then
							gg['saveVariable']( {
								P3c[1]
							}, cfgPath3)
							file.write(P3c[1]..'/落叶云验证-'..App['data'][C4d-4]['name']..'.lua', example(App['data'][C4d-4]['id']))
							gg['alert']('已保存至目录\n'..P3c[1]..'/落叶云验证-'..App['data'][C4d-4]['name']..'.lua')
						end

						elseif menu4[C5e]=='RC4d秘钥' then

						local RC4d=Cloud2.Security(16)
						gg['copyText'](RC4d)
						gg['prompt']( {
							'RC4d秘钥:'
						}, {
							RC4d
						}, {
							'text'
						}
						)
						elseif menu4[C5e]=='传输安全' then
						P2b=gg['prompt']( {
							'RC4d秘钥\n用于RC4d加解密', '时间差校验\n对客户设备时间与服务器时间进行时差校验，设置 0 则不校验',
						}, {
							App['data'][C4d-4]['rc4_key'], App['data'][C4d-4]['mi_time'],
						}, {
							'text', 'text'
						}
						)
						if P2b then
							gg['alert2']('传输安全', Transmission(P2b[2], P2b[1], App['data'][C4d-4]['id']))
							goto renovate5
						end

						elseif menu4[C5e]=='应用编辑' then

						if App['data'][C4d-4]['active']=='y' then
							active= true
							else
							active= nil
						end
						P1a=gg['prompt']( {
							'应用名称', '应用公告', '应用版本号', '应用版本信息', '应用开关'
						}, {
							App['data'][C4d-4]['name'], App['data'][C4d-4]['app_gg'], App['data'][C4d-4]['version'], App['data'][C4d-4]['version_info'], active,
						}, {
							'text', 'text', 'text', 'text', 'checkbox'
						}
						)
						if P1a then
							gg['alert2']('应用编辑', AppEdit(P1a[1], P1a[2], P1a[3], P1a[4], P1a[5], App['data'][C4d-4]['id']))
							goto renovate5
						end

					end

					else
					gg['setVisible']( false )
				end

			end

		end

	end
	appManagement=function ()
:: renovate4 ::
		App, menu3=Application_info(), {

		}
		menu3[#menu3+1]=logo..'\n创建应用'
		menu3[#menu3+1]='删除应用'
		menu3[#menu3+1]='返回上页\n'..logo
		Appid, AppName={

		}, {

		}

		if menu3[0] then

			for _=0, #App['data'] do
				menu3[#menu3+1]='应用名称: '..App['data'][_]['name']..'\n创建日期: '..App['data'][_]['date']
				Appid[#Appid+1]=App['data'][_]['id']
				AppName[#AppName+1]=App['data'][_]['name']
			end

		end

		while true do

			if gg['isVisible']( true ) then
				C4d=gg['choice'](menu3, nil , Loginback['name']..'\n'..Loginback['qq']..'@qq.com')
				if C4d then

					if menu3[C4d]=='返回上页\n'..logo then
						Loggedin()
						elseif menu3[C4d]==logo..'\n创建应用' then
						P1a=gg['prompt']( {
							'应用名称', '应用版本'
						}, {
							'', '1.0'
						}, {
							'text', 'text'
						}
						)
						if P1a then
							gg['alert2']('创建应用', addApplication(P1a[1], P1a[2]))
							goto renovate4
						end

						elseif menu3[C4d]=='删除应用' then
						multiChoice=gg['multiChoice'](AppName)
						if multiChoice then

							for i=1, #App['data']+1 do

								if multiChoice[i] then
									DeleteApp(Appid[i])
								end

							end
							gg['alert2']('删除应用', '删除成功！')
							goto renovate4
						end

						else
						editingApp()
					end

					else
					gg['setVisible']( false )
				end

			end

		end

	end
	Loggedin=function ()
		while true do

			if gg['isVisible']( true ) then

				local menu2={

				}
				menu2[#menu2+1]='每日签到'
				menu2[#menu2+1]='应用管理'
				menu2[#menu2+1]='开通会员'
				menu2[#menu2+1]='切换账号'
				menu2[#menu2+1]='退出程序'
				C2b=gg['choice'](menu2, nil , Loginback['name']..'\n'..Loginback['qq']..'@qq.com')
				if C2b then

					if menu2[C2b]=='每日签到' then
						gg['alert2']('每日签到', ReceiveCard())
						elseif menu2[C2b]=='退出程序' then
						primaryMenu(menuControl)
						elseif menu2[C2b]=='切换账号' then
						infoCgf.login2= nil
						gg['saveVariable'](infoCgf, cfgPath)
						owner()
						elseif menu2[C2b]=='应用管理' then
						appManagement()
						elseif menu2[C2b]=='账号信息' then
						print(property())
						elseif menu2[C2b]=='开通会员' then
						menu3={

						}
						menu3[#menu3+1]='权限级别: 白银会员\n权限介绍: 可创建应用3个 开通送300张卡密额度（续费送200卡密额度） 签到奖励50～100卡密额度 支持接口独立配置、备注功能 不支持发展代理、自定义前缀、自动生成示例\n'
						menu3[#menu3+1]='权限级别: 黄金会员\n权限介绍: 可创建应用5个 开通送500张卡密额度（续费送300卡密额度） 签到奖励100～130卡密额度 开通代理权限(开通赠送5代理额度) 支持接口独立配置、备注功能、自定义前缀\n'
						menu3[#menu3+1]='权限级别: 钻石会员\n权限介绍: 可创建应用10个 开通送1000张卡密额度（续费送800卡密额度） 签到奖励130～150卡密额度 开通代理权限(开通赠送10代理额度) 支持接口独立配置、备注功能、自定义前缀、自动生成示例 每周可领取300扭蛋币\n'
						menu3[#menu3+1]='权限级别: 星耀会员\n权限介绍: 可创建应用20个 开通送3000张卡密额度（续费送1500卡密额度） 签到奖励150～200卡密额度 免费开通低于10元接口及以上权限 每周可领取800扭蛋币\n'
						menu3[#menu3+1]='权限级别: 荣耀会员\n权限介绍: 可创建应用30个 开通送5000张卡密额度（无需续费） 签到奖励200～250卡密额度 免费开通所有接口及以上所有权限 每周可领取1200扭蛋币\n'
:: renovate3 ::

						local data=property()
						C3c=gg['choice'](menu3, nil , '余额: '..data['nonCash']..'\n'..data['Authority']..'\n'..data['date']..'\nTips：荣耀会员仅对落叶云验证有贡献或其他特殊途径获取')
						if C3c then
							gg['alert2']('开通会员', member(C3c))
							goto renovate3
						end

					end

					else
					gg['setVisible']( false )
				end

			end

		end

	end
	owner=function ()
		while true do

			if gg['isVisible']( true ) then

				if infoCgf.login2 then
					Loginback, Cookie=infoCgf.login2[1], infoCgf.login2[2]
					Loggedin()
				end

				local menu={

				}
				menu[#menu+1]=logo..'\n注册账号'
				menu[#menu+1]='添加账号'
				if #infoCgf~=0 then
					menu[#menu+1]='删除账号'
				end
				menu[#menu+1]='退出程序\n'..logo
				for i=1, #infoCgf do
					menu[#menu+1]=infoCgf[i][3]..'\n'..infoCgf[i][1]
				end

:: renovate2 ::
				C1a=gg['choice'](menu, nil , '落叶云验证管理')
				if C1a then

					if menu[C1a]==logo..'\n注册账号' then
						gg.goURL(Url2..'/user/reg.php')
						elseif menu[C1a]=='退出程序\n'..logo then
						primaryMenu(menuControl)
						elseif menu[C1a]=='添加账号' then

:: start2 ::

						local acc=gg['prompt']( {
							'账号:', '密码:'
						}, {
							z1 or '', m1 or ''
						}, {
							'text', 'text'
						}
						)
						if acc then
							z1, m1=acc[1], acc[2]
							for i=1, #acc do

								if acc[i]=='' then

									return gg['alert']('参数有误')
								end

							end

:: reno ::
							_Cookie, _Content=getVerification()
							imagePath='/sdcard/Android/image.png'
							file.write(imagePath, _Content)
							yard=VerificationCode(imagePath, '验证码', {
								130, 50
							}
							)
							if tostring(yard)=='1' then

								goto reno
							end
							Cookie, Loginback=Login_interface(acc[1], acc[2], yard, _Cookie)
							if not Loginback['name'] then
								gg['alert2']('登录失败', '凭证无效\n'..Loginback['msg'])
								goto renovate2
							end
							infoCgf[#infoCgf+1]={
								acc[1], acc[2], Loginback['name']
							}
							infoCgf.login2={
								Loginback, Cookie
							}
							gg['saveVariable'](infoCgf, cfgPath)
							z1, m1= nil , nil
							Login_interface()
						end

						elseif menu[C1a]=='删除账号' then

						local t={

						}

						for i=1, #infoCgf do
							t[#t+1]=infoCgf[i][1]
						end
						multiChoice=gg['multiChoice'](t)
						if multiChoice then

							local count={

							}

							for i, v in pairs(multiChoice) do
								count[#count+1]=i
							end

							for k=#count, 1, -1 do
								table.remove(infoCgf, count[k])
							end
							gg['saveVariable'](infoCgf, cfgPath)
						end

						else

:: reno ::
						_Cookie, _Content=getVerification()
						imagePath='/sdcard/Android/image.png'
						file.write(imagePath, _Content)
						yard=VerificationCode(imagePath, '验证码', {
							130, 50
						}
						)
						if tostring(yard)=='1' then

							goto reno
						end
						Cookie, Loginback=Login_interface(infoCgf[C1a-4][1], infoCgf[C1a-4][2], yard, _Cookie)
						if not Loginback['name'] then
							gg['alert2']('登录失败', '凭证无效\n'..Loginback['msg'])
							goto renovate2
						end
						infoCgf.login2={
							Loginback, Cookie
						}
						gg['saveVariable'](infoCgf, cfgPath)
						Loggedin()
					end

					else
					gg['setVisible']( false )
				end

			end

		end

	end
	owner()
end
Containerid={
}
Containerid[#Containerid+1]='▤管理菜单'
Containerid[#Containerid+1]='功能名称: 落叶云更\n功能描述: 搭配RLGG可实现内置/云更新&加密\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 免费加密工具 v1\n功能描述: 单纯使用string.dump编译，不推荐加密重要文件\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: Lua代码格式化 v1\n功能描述: 格式化让代码看起来更美观\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 加入我们\n功能描述: 点击跳转落叶官方交流群\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 手机号查绑 v1\n功能描述: 输入手机号可获取所在省份等信息\n最后更新: '.. Rq .. '\n\n' ---5
Containerid[#Containerid+1]='功能名称: 落叶文件转内置 v1\n功能描述: 上传文件可获得内置代码\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 落叶链接转内置 v1\n功能描述: 输入链接可获得内置代码\n最后更新：'.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 下载云脚本 v1\n功能描述: 输入文件外链下载文件至本地\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: Base64编码 v1\n功能描述: 将链接转为Base64编码格式，提供解码\n最后更新：'.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: Base64解码 v1\n功能描述: 将链接转为Base64编码格式，提供编码\n最后更新：'.. Rq .. '\n\n' --10
Containerid[#Containerid+1]='功能名称: 代码压缩 v1\n功能描述: 将代码压缩成一行，慎用\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: utf8.char转换 v1\n功能描述: 将链接转为utf8.char编码并保存至本地\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 二进制转RL执行 v1\n功能描述: C/C++二进制文件转RL执行\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: PING网站 v1\n功能描述: 对指定域名或IP进行PING操作，可指定地域节点，可以检测域名或服务器连通性。\n最后更新：'.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: 身份证归属地查询 v1\n功能描述: 输入身份证查询归属地，精确至县级\n最后更新：'.. Rq .. '\n\n' --15
Containerid[#Containerid+1]='功能名称: 链接转二维码 v1\n功能描述: 将链接转为二维码PNG格式并保存至本地\n最后更新: '.. Rq .. '\n\n'
Containerid[#Containerid+1]='功能名称: RLGG官方工具\n功能描述: 此为RL官方工具箱,支持正版\n最后更新: '.. Rq .. '\n\n'
Containerid2={
}

for _, v in pairs(Containerid) do

	if Containerid[_]~='▤管理菜单' then
		Containerid2[#Containerid2+1]=Containerid[_]
	end

end
Containerid2[1]=function ()
	NetworkDiskLogin()
end
Containerid2[2]=function ()
	filePath=gg['getFile']()
	cfgPath=gg['EXT_FILES_DIR']:gsub('%lua$', '')..'/RLupload.cfg'
	cfgFile, infoCgf=loadfile(cfgPath), nil
	if cfgFile then
		infoCgf=cfgFile()
		cfgFile= nil
	end

	if not infoCgf then
		infoCgf={
			filePath
		}

	end
	byt=gg['prompt']( {
		'选择文件: '
	}, infoCgf, {
		'file'
	}
	)
	if byt then
		time=os.clock()
		fileContent=Cloud.read(byt[1])
		gg['saveVariable'](byt, cfgPath)
		data=encrypt(byt[1], true )
		gg['alert']('耗时: '..calc_time(time)..'\n文件已保存至目录\n'..byt[1]..'.lua')
	end

end
Containerid2[3]=function ()
	while true do
    -- 显示菜单选项
    local choice = gg.choice({"开始", "退出"}, nil, "Lua代码格式化工具")
    if choice == 2 then -- 选择退出
        return
    end
    -- 提示用户选择Lua源码文件
    local filePath = gg.prompt({"请选择Lua源码文件："}, storages("Lua代码格式化工具").input or {storages.public().lastfile or gg.EXT_STORAGE}, {"file"})
    if not filePath then -- 如果用户取消操作
        return
    end
    -- 保存用户选择的文件路径
    storages("Lua代码格式化工具").input = filePath
    if storages.public() then
        storages.public().lastfile = filePath[1]
    end
    -- 检查文件是否存在
    if not file.exists(filePath[1]) then
        gg.alert2("你选择的文件不存在，请重新选择")
        goto continue -- 跳过后续处理，重新选择文件
    end
    -- 尝试读取文件内容
    local fileContent = file.read(filePath[1])
    if not fileContent then
        gg.alert2("无法读取文件内容，请检查文件是否损坏")
        goto continue
    end
    -- 尝试格式化代码
    local success, formattedCode = pcall(luaCodeFormat, fileContent)
    if not success then
        gg.alert2("格式化失败", formattedCode) -- formattedCode 是错误信息
        goto continue
    end
    -- 检查格式化后的代码是否为空
    if not formattedCode or formattedCode == "" then
        gg.alert2("格式化后的代码为空，请检查格式化函数")
        goto continue
    end
    -- 将原文件备份
    local backupFilePath = filePath[1] .. ".bak"
    if not os.rename(filePath[1], backupFilePath) then
        gg.alert2("备份文件失败，请检查文件权限")
        goto continue
    end
    -- 将格式化后的代码写入原文件
    if not file.write(filePath[1], formattedCode) then
        gg.alert2("写入文件失败，请检查文件权限")
        goto continue
    end
    -- 提示格式化成功
    local elapsedTime = os.stopwatch()()
    gg.alert2("格式化成功", string.format("耗时：%.2fs\n文件保存在：%s", elapsedTime, filePath[1], backupFilePath))
    ::continue::
end

end
Containerid2[4]=function ()
	gg.alert("虚拟机用户点击前需确保安装最新版本QQ，否则无法跳转")
	qq.joinGroup("303554243")
end

Containerid2[5]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cHM6Ly95dW4ubHVveWVrai50b3AvZi93MHR5LyVFNiU5RiVBNSVFNyVCQiU5MS5sdWElNUIlRTUlOEElQTAlRTUlQUYlODYlRTUlQUUlOEMlRTYlODglOTAlNUQubHVhIik")
end
Containerid2[6]=function ()
	zhang()
end

Containerid2[7]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC82ODAyODc3MDE4NTM5Y2YwODM2OGUwYzc4N2U5ZWMwNS5sdWEiKQ")
end
Containerid2[8]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC9iN2M3MjY4MmI5ZDU3NGEwMWExZTE0NTdmMzE0YmFiOC5sdWEiKQ")
end

Containerid2[9]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC9mZTViYjI3YzYwMDdkZmFmZTVhNGFiODJhZDNkZDFmMy5sdWEiKQ")
end

Containerid2[10]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC8yY2UyNThhZGM3MmZmMzM2YmJjM2JkZjU4ODM3OGU5NC5sdWEiKQ")
end

Containerid2[11]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC81N2JhY2E4NzIwYTk5ZGZiNWU1OWUxNGFjMDgwZWVkMi5sdWEiKQ")
end

Containerid2[12]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC81N2QyNTQ4ZTBkNDAzYjljM2QyZGVmMGNmZDBkYmJkYy5sdWEiKQ")
end
Containerid2[13]=function ()
	cfgPath = gg['EXT_FILES_DIR']..'/binarySystem[tsuki].ini'
	cfgFile, infoCgf = loadfile(cfgPath), nil
	if not cfgFile then
		infoCgf = {'/sdcard/'}
	end
	if cfgFile then
		infoCgf = cfgFile()
		cfgFile = nil
	end

	while true do
		if gg['isVisible'](true) then
			p = gg.prompt({"请选择二进制文件:","ROOT","输出执行结果:",},infoCgf,{"file","checkbox","checkbox"})
			if p then
				local elfFilePath = p[1]
				gg['saveVariable'](p, cfgPath)
				local elfFile = io.open(elfFilePath, 'rb')
				if elfFile then
					local elfContent = elfFile:read('*all')

					local outputFileName = "output.bin"
					local outputFile = io.open(outputFileName, "wb")

					-- 将读取的二进制数据写入新文件
					outputFile:write(elfContent)
					outputFile:close()

					elfFile:close()
					local encodedElf = (elfContent):zip():base64("en")
					if p[2]==true then
						scriptContent1 ="local shell=newShell(true)"
						else
						scriptContent1 ="local shell=newShell(false)"
					end
					if p[3]==true then
						scriptContent2 = [[print(cpp((']]..encodedElf..[['):base64('de'):unzip()))]]
						else
						scriptContent2 = [[cpp((']]..encodedElf..[['):base64('de'):unzip())]]
					end
					local scriptContent = [[
]]..scriptContent1..[[

function cpp(decodedElf)
        local tempFilePath = os.tmpname()
        local tempFileWrite = io.open(tempFilePath, 'wb')
        tempFileWrite:write(decodedElf)
        tempFileWrite:close()
        shell.cmd("chmod 777 "..tempFilePath)
        return1=shell.execFile(tempFilePath)
        os.remove(tempFilePath)
        return return1
end
]]..scriptContent2..[[
    ]]

					local scriptPath ='/storage/emulated/0/二进制转GG脚本.lua'
					local scriptFile = io.open(scriptPath, 'wb')
					scriptFile:write(scriptContent)
					scriptFile:close()
					gg['alert']('二进制文件已保存到\n'..scriptPath)
					os.exit()
					else
					gg['alert']('无法打开ELF文件')
				end

				else
				gg['setVisible'](false)
			end
		end
	end
end

Containerid2[14]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC8zY2IzNDRlNTcxYzhjN2FkMDI2Yzg2YTAxY2I3MjM4NS5sdWEiKQ")
end

Containerid2[15]=function ()
	loadYunLua("https://yun.luoyekj.top/f/x2ux/%E8%BA%AB%E4%BB%BD%E8%AF%81.lua%5B%E5%8A%A0%E5%AF%86%E5%AE%8C%E6%88%90%5D.lua")
end

Containerid2[16]=function ()
	loadYunLua("httpBbG9hZFl1bkx1YSgiaHR0cDovL3dsLmx1b3lleXVuLmljdS9kb3duLnBocC9mMTYyZTRiZmMyYTUzZGY5YjliMTMzMjZmYWFlZGViYy5sdWEiKQ")
end

Containerid2[17]=function ()
	loadYunLuaGroup("httpBAADrLFGXdLgcvhm7mbroRrQRXR+92ntWtDZYyPAD+AKpW/l7yVv5m/Z7+YtmEu+9ELoY3Kr2pJpaiLFWRZXlhaZW7VtdzbBVzY5uPNUvK4yaKA/RmU/JV5oPDqucjC5OGqt3D+lsb0+q6GpNMNQ2dY7MCVNpT01Ragry1+xuqlWOrY2LGYssP+lPKNVJvzJtqr8JlGhqaroKdjU5HI3rcC4K7o0eS+4U6m+cFVPVapVzjRi7GIt8ALCG6couQGLzKM5mErA3bkKYOSkc1HflHL22Gr6/M106cCtpztvYeCMm/2s")
end

deposit={
	Containerid
}
primaryMenu=function (first)
	while true do

		if gg['isVisible']( true ) then

:: main ::

			if #deposit==1 then
				page=''
				else
				page='(第'..#deposit..'页)'
			end
			C1=gg['choice'](first, nil , '落叶工具箱-'..BB..'\n当前共有'..#deposit[#deposit]-(1)..'个应用 '..page)
			if C1 then

				if Containerid[C1]=='▤管理菜单' then

					local search={

					}
					search[#search+1]='搜索应用'
					if #deposit>1 then
						search[#search+1]='返回上一页'
					end
					search[#search+1]='退出脚本'
:: main2 ::
					C2=gg['choice'](search, nil , '▤管理菜单')
					if C2 then

						if search[C2]=='搜索应用' then
							P1=gg['prompt']( {
								'请输入关键词'
							}, nil , {
								'text'
							}
							)
							if P1 then
								_1, _2={

								}, {

								}
								_1[#_1+1]='▤管理菜单'
								for i=2, #first do

									if string['find'](string['lower'](first[i]), string['lower'](P1[1])) then
										table.insert(_1, first[i])
									end

								end

								if #_1<2 then
									gg['alert']('没有关键词为 '..P1[1]..' 的应用哦~')
									goto main
								end
								deposit[#deposit+1]=_1
								menuControl=_1
								primaryMenu(_1)
								else

								goto main2
							end

							elseif search[C2]=='返回上一页' then

							if #deposit==1 then
								gg['alert']('已是初始页~')
								goto main
							end
							deposit[#deposit]= nil
							menuControl=deposit[#deposit]
							primaryMenu(deposit[#deposit])
							elseif search[C2]=='退出脚本' then
							os.exit()
						end

						else

						goto main
					end

					else

					for i=1, #Containerid do

						if deposit[#deposit][C1]==Containerid[i] then
							fun=i-1
						end

					end
					Containerid2[fun]()
					goto main
				end

			end
			gg['setVisible']( false )
		end

	end

end
menuControl=Containerid
primaryMenu(menuControl)