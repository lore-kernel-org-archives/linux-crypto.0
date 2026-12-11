Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007608;
	b=PEROJRHBr7OjYJpW9RBHiyXNlKcQztcUbtWjilefKIAptlEK7twbqIJo/6LR2YYvGkfz
	 v6jIQEjxwWnUNeUCeohk73KtoWtR8UC+4c1ETTeWgN735RbRJt3PZj+PKQgllcWy7rmGl
	 2tQCFUsdqn/fhDsvg6DrfNKCuA067xF6l9wR3LNID0ipwjZsNjjWekA69GvJ3maJW/b7o
	 eEubz5ealRMOIVJcGH15ufWzEh+EHchdrYjw7sLN+s1ZnyM9lc3EPWEj/4PG6Z/CHAmJi
	 KBp+/GkIb8E09VUnG9qOsEjTtK29cFo3GNzWcqX2b4bn7h2zE1Yxo395M/iN/715m9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007608;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=X1TX+wt83iVmmA5QNT4efDHBWbnmwl73sDw/rHUVQW8=;
	b=lfQHmxuqs1ecj60DDzE0sEZIwx6GW/UvrdlaVwQDI9iPsc4edfdKh8YT+zgUrDQMvrxu
	 53yA7MvcEUIAmi3Vn8WlT7utbygL1dPaQY4GXm4kr84xUiKSF1D3wLxojr/6IhDtwhLTu
	 mVu7FPF1tgjWMsCGq3GOFRgMjjdamMQjBXkqhKgsjybJ9QamsjWTC9/fI2kJR6WCKXYgU
	 OFzf/xALOCZuElw8AqfzpQ0EyXY3OZvtxm2TPPwBBMi9DeE9rs/TC7NXZ092k8cQpLl7T
	 yX2Jlzqm882ci6KVVjZZ+tHyy1pvCvvMPUmBToHiPquUb3SGob3G8N89evfiJ2jYmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=QVdyNhS4;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B3A606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 16:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=QVdyNhS4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=X1
	TX+wt83iVmmA5QNT4efDHBWbnmwl73sDw/rHUVQW8=; b=QVdyNhS4hdZvxjkCgh
	EhI2vdOogQX3MAVGGHxHN5mhhTc0x5BNrCXMPj6RgPFKSfzPFYkHLh/kl+xGsk+E
	KZFd4gnVRyRObIEnaTdb9J+7ZuRu0kHp7D0XdNGwmT8DVPvIOI5a4j8gHhOFEcwo
	JkFXfka66VJLMacjWDqMtiIlU=
Received: from pbo.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgDnd_LVKBxrzHfXFA--.62646S2;
	Sat, 12 Dec 2026 00:46:13 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stephan Mueller <smueller@chronox.de>,
	linux-crypto@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] crypto: af_alg - initialize first_rsgl table in af_alg_alloc_areq()
Date: Sat, 12 Dec 2026 00:46:11 +0800
Message-Id: <20261211164611.186502-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PikvCgDnd_LVKBxrzHfXFA--.62646S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1rJw4fAFWxuw1fCw47XFb_yoW8tFy8pF
	W3t3yrKrWkJw18Gr15t34fA3y8X398AFWrtryUGws3uws8trn5W342vFW3GF1aka1UKr4r
	tFWDKay5CF4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zina9fUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxYhqGscKNaeIAAA3-

Both _skcipher_recvmsg() and _aead_recvmsg() pass
areq->first_rsgl.sgl.sgt.sgl as req->dst to the underlying crypto
driver, expecting it to be a valid scatterlist even when the output
length is 0 (just as both callers initialize areq->tsgl as a 1-entry
scatterlist via sg_init_table(areq->tsgl, 1) when the input length is 0).

Currently, af_alg_alloc_areq() zeroes areq and assigns
areq->first_rsgl.sgl.sgt.sgl without calling sg_init_table(). When
af_alg_get_rsgl() is called with maxsize == 0 (for example, a 0-byte
final skcipher request, or an AEAD decryption with assoclen == 0 and
only the authentication tag where outlen == 0), its extraction loop does
not run and first_rsgl.sgl.sgl[ALG_MAX_PAGES + 1] is left without an
SG_END terminator. Any driver that counts or maps req->dst via
sg_nents() without an early cryptlen == 0 return (such as QAT
qat_alg_skcipher_blk_encrypt() or Nitrox nitrox_aes_encrypt() on kernels
prior to commit 7524070f26d8 ("crypto: af_alg - Drop support for off-CPU
cryptography"), or a cbc(paes) provider) walks past the 17-entry
first_rsgl.sgl.sgl array into trailing struct af_alg_async_req fields.

Initialize areq->first_rsgl.sgl.sgl with sg_init_table(..., 1) in
af_alg_alloc_areq() to match the empty areq->tsgl initialization;
af_alg_get_rsgl() reinitializes the table to ALG_MAX_PAGES whenever
output buffers are extracted.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified on mainline v7.4-rc6.

Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 crypto/af_alg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index ab84c4488a15..4f3be80f9b13 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -1199,6 +1199,7 @@ struct af_alg_async_req *af_alg_alloc_areq(struct sock *sk,
 	areq->areqlen = areqlen;
 	areq->sk = sk;
 	areq->first_rsgl.sgl.sgt.sgl = areq->first_rsgl.sgl.sgl;
+	sg_init_table(areq->first_rsgl.sgl.sgl, 1);
 	INIT_LIST_HEAD(&areq->rsgl_list);
 
 	return areq;
-- 
2.43.0

