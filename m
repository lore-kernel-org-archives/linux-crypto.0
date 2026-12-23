Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048760;
	b=YISbMNpE2MNrpr80VoorFvUTNKRpLaZcjPcDOYCGkURWumbOsjEpTyTcQZagVBT+1k7c
	 AW+YFtjY12LAX6QUGbzp5NPckoyqLjO43Otgyo+dw72U5ytXDQW+/OEHTW8nCtbUs20vw
	 vCLLHxvhaAbpCzbX78B7vLJzpu6XJpad5fCMeikVvDGJOlf2zFMINZAtnTmT3+OfKdx4S
	 ajbUmVhwRDRGKfDZMas3Sqhx2B+oETeeqw2wcaONfTx78OX3jCYWlUh5SRU/Z0Q/4y4N9
	 /aPOi+Dwyo8qF4tzBK02AuXB+lsW4jCmBxqfVDq58Cwp9+77D3xYC/VINRNGGcUO8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
	b=VZZSCSVdoYQ2qsS2VLFihAVAfxGqhFGFrCrJNLT5C8YeEsYZJosT8QNJaSJWToXifEOM
	 xfvmaeJdWqVBy/vLS6GugKeOvmRCOwmMjqLw7cyMuh01k2HKl+AZ24AAEmjkxFaHy8K3E
	 Nfs5mcBYf/ytqzd7G02yMfRKEMs5+OZ6kejhJvmLASAT4TyoK5m9oAfbkdaocDBzqFlsJ
	 El3XgUybYrPgCMO1wV5iUe4OYVMn/bwm34fNQr0geBogIcC+dMlGtifJNlpuNt7YljZX3
	 UrGQFdj8sDMkyJcDOpT8U4QYRLjchegxqEKxUujBGF38XAu3a8TD/cgGnmXJEhUz5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QT16+RS/";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7F4606A334
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7F4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT16+RS/
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b978so1334272c88.0
        for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 09:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048759; x=1798653559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
        b=QT16+RS/GhmCugHCEBQPe4vyY8WJ/FaJO/qgOK5eI+P/ei9iPXTX7GECkQtKJexZmS
         DQ2n4AKsaGONb7DaT+tCYM9MhfOuhL5kda54Jbol8LZpI3+SX6rv8bqctiku9tQXvX4j
         SBXVI2+fw2QuOrhhSkW9h9HmznXMMIJ8HSLibhe++CaByPgH4PB/nfjXdflYJbwFqsk9
         nBa/MNuEXwgZ0fcyGExECRqQky6PpvbjCPGtsv7ELHP1kIthegF+NqxYwXRAZBiS/uuo
         kApXwUZvB16VJ483ybR1TY50GSbu8kGaWJ54mFQvdjyXuGQQgK0cjVIufn5R4sGnZmJy
         QR/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048759; x=1798653559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DcxHyNFVEG900/S/svhh91+6uKInTKJdW5Is0XIWv4M=;
        b=X3p3CrTGJ+vNxPeUOeQqMCNN0nbZiFvZhkp9z4pnJMvGxTdd/aB0qRJfAtWE7LI+SU
         8cUqiZwNe8t6Eq7r6jewbmbCZIAF+Piz9WfVX6vDjQBQiVxAi7lnc4kD9fqY6W8KIgO1
         5AL+FO7CslvRL7229Heh1rvPrv6uIbGX5DKNZ4BfBybCfK2jBaktiEzo5ZI8P8BuZFsg
         5iP8bgSbkr1yzNyX/USO/l/4Od0reK7qavOgXdLg3xE3QeqPb1tmZGWbU0lv0k+TBzqj
         mMluul4bQ4gUMmxTFCEjUxnykWBgV0knV1kuLjwu78iOJlmX+sebBM5kg7BubukeziJD
         5HmQ==
X-Forwarded-Encrypted: i=1; AL+hErHU3XdUl1SFy6AQT34dlmOj4TzQ6kZHTnD3blt56zPfG4A1/nJnRYtv5Zu2UGSyDi9puazmmcS34Jgqu00=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ0BbjLG6LKxsNVNTKrL4oHLUxguKRnJaMFhvyuMj6hUicFk94
	rRB57Z8IrLJz6zfnBVdW4RlZnV3tBifLksS+vEJl1I0O3qzHnj/F+5Yf
X-Gm-Gg: AZFdTZdDEmgFY8jJANueIpLpxe9W7kNRp8fPw7vuonFr2KqgyubRYnFSzkoaD9q2XGC
	0rPBwVfstFPkaQmYg6KGNOBTYssG4LE/9Ir2w88hu2BBOT4hst7kMkZebJeN1TQqXhZ5BLowycr
	/f+ml51EDMU6M5gEqJWEeEEsG8OUIVtK2VToWB+1gxmXJDqgosnwaPffC0KhuqZA+/ncuL+IEOD
	7bW/9qwgmDvxSKwscFoI33xvUnacJFoz4gcDDaeCvX6D58Ar8jo5hWrPaT4uAxiQVJthVakZxzs
	fiErY9+yN3TZn4JKK8kl1jUy9jKtnNuf+TWM+cWFIN1+OK2crkjo59Z2P7QMk38chdF6XAux1Qy
	+lJjmTD41bE1BPrm9owGsjZ8W3Eb4tbXMJNBN2O21tTBVAhWoGqR3cCN7BM3KRCzXaKfqwDuAoo
	c8dLE6N+/+T2/K7jN1KBeqmocTGOY5Q8Y97bbvHdVhFh6pSvX8bsLOJHjHLWUvVLjprWDU4lHEE
	lDndU5hH86ny0aCRbmIypXGqSpakczP1yP2UYAMfI/9SXz+vtLIuWzeu/458rJQmpLu2LAzo0HK
	wHntZpwwTzHMcEnIernoIQe0+YPhC+KbYT57JtFHZGryBytt88qZQCrYHQmWAB1Nn4xloE1aswL
	xQ8Ii/2CbTpF2j78=
X-Received: by 2002:a05:701b:450f:20b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1c8b5f023c6mr7230653c88.7.1798048758840;
        Wed, 23 Dec 2026 09:59:18 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41784609c88.12.2026.12.23.09.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:18 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] crypto: aes-xts: honor continuation requests in xts-aes-lib
Date: Thu, 24 Dec 2026 01:59:14 +0800
Message-ID: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The AF_ALG skcipher interface marks continuation requests with
CRYPTO_SKCIPHER_REQ_CONT.  The library xts(aes) implementation always
passes cont=false to aes_xts_encrypt() and aes_xts_decrypt(), so a
partial AF_ALG recvmsg() that resumes with the next tweak stored in
req->iv encrypts that tweak again and returns wrong ciphertext for all
blocks after the first chunk.

Honor CRYPTO_SKCIPHER_REQ_CONT in both the linear and nonlinear
AES-XTS paths so incremental requests continue from the saved tweak.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 crypto/aes.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 367bd4f..167c842 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -564,7 +564,7 @@ static noinline int crypto_aes_xts_crypt_nonlinear(struct skcipher_request *req,
 	u8 tmp[2 * AES_BLOCK_SIZE] __aligned(__alignof__(long));
 	unsigned int main_len = req->cryptlen;
 	unsigned int tail_len = main_len % AES_BLOCK_SIZE;
-	bool cont = false;
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(tail_len)) {
 		/*
@@ -592,13 +592,14 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 {
 	const struct aes_xts_key *key =
 		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(req->cryptlen < AES_BLOCK_SIZE))
 		return -EINVAL;
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, cont);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
@@ -609,13 +610,14 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 {
 	const struct aes_xts_key *key =
 		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(req->cryptlen < AES_BLOCK_SIZE))
 		return -EINVAL;
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, cont);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
-- 
2.50.1 (Apple Git-155)

