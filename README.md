#curl

curl -X POST 'https://api.treasurect.site/api/llm/chat' \
-H 'Content-Type: application/json' \
-H 'Authorization: ${TOKEN}' \
-d '{
"modelId": "qwen-flash",
"messages": [
{
"role": "USER",
"contents": [
{
"type": "TEXT",
"text": "你好,查询今天青岛的天气"
}
]
}
],
"options": {
"temperature": 0.7,
"reasoningEffort": "medium"
},
"tools": [
{
"type": "function",
"function": {
"name": "calculator",
"description": "执行基础四则运算",
"parameters": {
"type": "object",
"properties": {
"operation": {
"type": "string",
"enum": ["add", "subtract", "multiply", "divide"],
"description": "运算类型"
},
"a": {
"type": "number",
"description": "左操作数"
},
"b": {
"type": "number",
"description": "右操作数"
}
},
"required": ["operation", "a", "b"]
}
}
},
{
"type": "function",
"function": {
"name": "get_weather",
"description": "查询指定城市的天气信息",
"parameters": {
"type": "object",
"properties": {
"city": {
"type": "string",
"description": "城市名称，例如 Beijing"
},
"unit": {
"type": "string",
"enum": ["celsius", "fahrenheit"],
"description": "温度单位"
}
},
"required": ["city"]
}
}
},
{
"type": "function",
"function": {
"name": "get_user_info",
"description": "根据用户 ID 查询用户信息",
"parameters": {
"type": "object",
"properties": {
"userId": {
"type": "string",
"description": "用户唯一 ID"
},
"fields": {
"type": "array",
"items": {
"type": "string"
},
"description": "需要返回的字段，例如 nickname、email"
}
},
"required": ["userId"]
}
}
}
]
}'


# esponse

{
"id": "chatcmpl-8ca2cd76-c9cd-9539-9c4d-cfa72079d526",
"model": "qwen3.8-flash",
"content": "",
"toolCalls": [
{
"id": "call_0f5af3796bab4e5e840195a6",
"type": "function",
"name": "get_weather",
"arguments": "{\"city\": \"Qingdao\"}"
}
],
"usage": {
"promptTokens": 535,
"completionTokens": 52,
"totalTokens": 587
},
"finishReason": "tool_calls"
}



