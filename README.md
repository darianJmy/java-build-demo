# Java HTTP 示例

服务默认监听 8080 端口，访问根路径返回纯文本 `hello world`。

以下示例使用宿主机端口 18080。直接运行 JAR 时可通过环境变量 `PORT` 修改监听端口。

## Docker 多阶段构建

第一阶段使用 Maven 和 JDK 17 打包，第二阶段使用 JRE 17 运行生成的 JAR。

```sh
docker build -t hello-http .
docker run --rm -p 18080:8080 hello-http
```

## 本地运行

安装 JDK 17 和 Maven 后执行以下命令。

```sh
mvn package
PORT=18080 java -jar target/hello-http.jar
```

## 验证

在另一个终端执行 `curl -i http://localhost:18080/`，应看到 HTTP 200 和正文 `hello world`。
