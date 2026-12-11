Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006433;
	b=oSB6CEVQ3V5lAIHXwoivFssZQcn0V9nQdXlkAayLak1KUwdFQDb+4lcS7JMD2qIftXLa
	 0TEFvGrUAdhkqgtcj6TdQftcbdNaoHpzBJKJJXxDy+n0hMDlwH0QJJjziP93GAMK7AJ2a
	 Uns8P9HbuMDTPaKgrTccDABdpAH1DBhY3/PUTs4g9IgSyKsWlD9kT5mqx6eWB+OAvT3G7
	 3tdi2wjMGoKpUVNSV4sHaGnN8OCp85x4p3m93ZgdQPGPNKMQ1opVF8VJxhfDBhJakqbnD
	 2C1CkEaeN+7eodLWf3cWtPQO2J3mhwdKDnCWLpEUFvpUQtF1bRJ4YuXEceQ7v89uDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006433;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=muAsNhuGlVZT3GOYY6vsZ+I8dD5SGIsjU7pHq7kdLhQ=;
	b=ovqBXJKTyTAhH14FB6LHFW1Jbkibn4RdFv3I+3LECtnP/0+5GI8AsaKHH7xjOJDAN28h
	 4cwHgCqTqr+V2z+NapizyZMLNciYqSBw90mZLON8owdcu/QCuxadGg4CyMb71ijFnUTtb
	 dvISqpkenkW/y3ASq/4KYUX/5/HfpP5s12Xq5XIeSdXkNwAkXzMGjOLBxd/lmhZqgw9Ic
	 VtbKVLGTlFBEbqnkGlI0h+kmhX4CnfZk1zC2/EgYExMd+IJsyyDGlYZldPG5gmI4dGkBD
	 sWNA9LYyGV9qE2BiVmr8/M1Qhqj3Z2Es6tYxjh3kKOhl9T0+s5INYSYObqbwZPkIEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AEbwtt1i;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC752606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 16:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC752606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AEbwtt1i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mu
	AsNhuGlVZT3GOYY6vsZ+I8dD5SGIsjU7pHq7kdLhQ=; b=AEbwtt1ichzgOYMQyy
	HHPcQBeshdfDihFG2mzXB9AOX9yskyE+avVa9kUcdG7nwB+HNJOergHYGkhd/1Bc
	R8F/gr8dlkarM/9Lh1FdXniVM50gEgqteOwtGkKILgJH696OCYlQjCVxq70pQWKA
	qTLi8JJvM9ICWjH2gc9IaCFUc=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3gDRDJBxrAjiGLQ--.74S2;
	Sat, 12 Dec 2026 00:26:44 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Forest Huang <foresthhys@163.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2] crypto: skcipher - reject unsupported continuations
Date: Sat, 12 Dec 2026 00:26:43 +0800
Message-ID: <20261211162643.1426847-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261209170407.632979-1-foresthhys@163.com>
References: <20261209170407.632979-1-foresthhys@163.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgC3gDRDJBxrAjiGLQ--.74S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw4xtw4rXFWfJFy5tFyDAwb_yoWxZryrpF
	4IkFZayFy5JF42934xJF95JryrG3Wfua12kw48Cr93GF97XrWrWrZ2yw15ZFW5XFn8JFyU
	tr4q9w45uw1qgFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRhXosUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8gT7A2scJES0pAAA3J

crypto: skcipher - reject unsupported continuations

AF_ALG marks partial skcipher requests with CRYPTO_SKCIPHER_REQ_CONT
or CRYPTO_SKCIPHER_REQ_NOTFINAL.  crypto_skcipher forwards these
requests to every algorithm, although most implementations do not
preserve state across requests.  xts(aes) then silently returns
ciphertext that differs from one-shot processing.

Add an explicit capability for algorithms that support partial requests.
lskcipher implementations support them by construction.  Opt in the ECB,
CBC, and CTR implementations that already handle incremental requests,
and reject partial requests for all other algorithms before AF_ALG
returns a partial result.

Signed-off-by: Forest Huang <foresthhys@163.com>

---

Changes in v2:

- Rework the fix from an xts(aes)-specific continuation change into a
  generic skcipher capability check.
- Remove the incorrect Fixes tag.
- Add coverage for rejected XTS continuations and preserved ECB/CBC/CTR
  continuation.

Testing:
- Unmodified kernel: xts(aes) MSG_MORE and short-receive continuation
  return data that differs from one-shot output.
- Patched kernel: both paths return EOPNOTSUPP.  One-shot xts(aes)
  encryption and decryption succeed.  ECB, CBC, and CTR continuation
  match one-shot output.  xts(camellia) continuation is rejected.
- The patch passes checkpatch --strict with no findings.

Original-bug reproducer and logs:
console output:
https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/console-output.txt
kernel config:
https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/kernel-config.txt
reproducer:
https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/poc.c

 crypto/aes.c              |  3 +++
 crypto/algif_skcipher.c   |  5 +++++
 crypto/ctr.c              |  1 +
 crypto/skcipher.c         | 10 ++++++++++
 include/crypto/skcipher.h | 21 +++++++++++++++++++++
 5 files changed, 40 insertions(+)

diff --git a/crypto/aes.c b/crypto/aes.c
index 9508a975d8ea..4caf06638a12 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -612,6 +612,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "ecb-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_flags = CRYPTO_ALG_SKCIPHER_CONT,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -628,6 +629,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "cbc-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_flags = CRYPTO_ALG_SKCIPHER_CONT,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -673,6 +675,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "ctr-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_flags = CRYPTO_ALG_SKCIPHER_CONT,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
index 291dbd698932..55a7adf8d973 100644
--- a/crypto/algif_skcipher.c
+++ b/crypto/algif_skcipher.c
@@ -137,6 +137,11 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 	if (ctx->more || len < ctx->used) {
 		size_t excess = len % bs;
 
+		if (!crypto_skcipher_supports_cont(tfm)) {
+			err = -EOPNOTSUPP;
+			goto free;
+		}
+
 		len -= excess;
 		iov_iter_revert(&msg->msg_iter, excess);
 
diff --git a/crypto/ctr.c b/crypto/ctr.c
index a388f0ceb3a0..7393739c1958 100644
--- a/crypto/ctr.c
+++ b/crypto/ctr.c
@@ -147,6 +147,7 @@ static int crypto_ctr_create(struct crypto_template *tmpl, struct rtattr **tb)
 
 	/* CTR mode is a stream cipher. */
 	inst->alg.base.cra_blocksize = 1;
+	inst->alg.base.cra_flags |= CRYPTO_ALG_SKCIPHER_CONT;
 
 	/*
 	 * To simplify the implementation, configure the skcipher walk to only
diff --git a/crypto/skcipher.c b/crypto/skcipher.c
index 617e840432b1..5d7c5a7bd9a3 100644
--- a/crypto/skcipher.c
+++ b/crypto/skcipher.c
@@ -439,6 +439,11 @@ int crypto_skcipher_encrypt(struct skcipher_request *req)
 
 	if (crypto_skcipher_get_flags(tfm) & CRYPTO_TFM_NEED_KEY)
 		return -ENOKEY;
+	if (unlikely((req->base.flags &
+		      (CRYPTO_SKCIPHER_REQ_CONT |
+		       CRYPTO_SKCIPHER_REQ_NOTFINAL)) &&
+		     !crypto_skcipher_supports_cont(tfm)))
+		return -EOPNOTSUPP;
 	if (alg->co.base.cra_type != &crypto_skcipher_type)
 		return crypto_lskcipher_encrypt_sg(req);
 	return alg->encrypt(req);
@@ -452,6 +457,11 @@ int crypto_skcipher_decrypt(struct skcipher_request *req)
 
 	if (crypto_skcipher_get_flags(tfm) & CRYPTO_TFM_NEED_KEY)
 		return -ENOKEY;
+	if (unlikely((req->base.flags &
+		      (CRYPTO_SKCIPHER_REQ_CONT |
+		       CRYPTO_SKCIPHER_REQ_NOTFINAL)) &&
+		     !crypto_skcipher_supports_cont(tfm)))
+		return -EOPNOTSUPP;
 	if (alg->co.base.cra_type != &crypto_skcipher_type)
 		return crypto_lskcipher_decrypt_sg(req);
 	return alg->decrypt(req);
diff --git a/include/crypto/skcipher.h b/include/crypto/skcipher.h
index 4efe2ca8c4d1..7792340e2943 100644
--- a/include/crypto/skcipher.h
+++ b/include/crypto/skcipher.h
@@ -26,6 +26,12 @@
 /* Set this bit if the skcipher operation is not final. */
 #define CRYPTO_SKCIPHER_REQ_NOTFINAL	0x00000002
 
+/*
+ * Set if the skcipher algorithm supports non-final and continuation
+ * requests.  lskcipher algorithms support them by construction.
+ */
+#define CRYPTO_ALG_SKCIPHER_CONT	0x80000000
+
 struct scatterlist;
 
 /**
@@ -377,6 +383,21 @@ static inline struct skcipher_alg_common *crypto_skcipher_alg_common(
 			    struct skcipher_alg_common, base);
 }
 
+/**
+ * crypto_skcipher_supports_cont() - check partial request support
+ * @tfm: cipher handle
+ *
+ * Return: true if @tfm supports non-final and continuation requests.
+ */
+static inline bool crypto_skcipher_supports_cont(struct crypto_skcipher *tfm)
+{
+	const struct skcipher_alg_common *alg = crypto_skcipher_alg_common(tfm);
+
+	return (alg->base.cra_flags & CRYPTO_ALG_TYPE_MASK) ==
+			CRYPTO_ALG_TYPE_LSKCIPHER ||
+	       (alg->base.cra_flags & CRYPTO_ALG_SKCIPHER_CONT);
+}
+
 static inline struct skcipher_alg *crypto_skcipher_alg(
 	struct crypto_skcipher *tfm)
 {

