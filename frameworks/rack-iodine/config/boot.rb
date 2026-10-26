require_relative '../app'

tls = Iodine::TLS.new
tls.add_cert(cert: ENV.fetch('TLS_CERT', '/certs/server.crt'),
             key:  ENV.fetch('TLS_KEY',  '/certs/server.key'))

Iodine.listen(url: 'https://0.0.0.0:8080', handler: App.new)
Iodine.listen(url: 'https://0.0.0.0:8081', handler: App.new, tls: tls)
